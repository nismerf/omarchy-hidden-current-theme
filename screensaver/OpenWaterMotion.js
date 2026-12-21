// Art-directed koi motion, reference plane 1440x960. Coordinates remain continuous.
function clamp(x,a,b) { return Math.max(a,Math.min(b,x)); }
function angle(a) { return Math.atan2(Math.sin(a),Math.cos(a)); }
function random(f) { f.seed=(1664525*f.seed+1013904223)>>>0; return f.seed/4294967296; }
function initial() {
    var fish=[];
    const varieties=['kohaku','ogon','shiroutsuri','showa','asagi','sanke','kohaku','asagi','shiroutsuri','showa','ogon','sanke','kohaku','asagi'];
    const lengths=[220,190,148,132,124,104,82,94,90,78,86,72,70,88];
    for(var i=0;i<14;i++) fish.push({id:i,seed:971+i*7981,
        variety:varieties[i],build:.94+(i*5%7)*.02,
        x:720+510*Math.cos(i*2.4),y:480+310*Math.sin(i*2.4),heading:i*2.4+1,
        yawRate:0,steer:0,pace:'cruise',paceClock:2+i*.73,
        temper:.85+(i*7%13)/13*.25,wish:12+i%5*2,passage:0,direction:1,routeClock:0,
        speed:10+i%7*1.5,length:lengths[i],phase:i*1.7,turn:0,effort:.3,
        strokeClock:i*.73,depth:.08+i%6*.105,depthTarget:.08+i%6*.105,vertical:0,
        roll:0,pitch:0,mode:'school',clock:2+i*1.8,tx:800,ty:550});
    return fish;
}
function step(fish,t,dt,bed) {
    dt=clamp(dt,0,.05);bed=bed||[];
    return fish.map(function(old,i) {
        var f=Object.assign({},old),adult=i<2;
        f.clock-=dt;f.paceClock-=dt;f.strokeClock+=dt;
        if(f.paceClock<=0) {
            var choice=random(f);
            f.pace=choice<.24?'slow':choice<.65?'glide':'cruise';
            f.paceClock=9+random(f)*16;
            var range=f.pace==='slow'?[5,9]:f.pace==='glide'?[10,17]:[18,28];
            f.wish=(range[0]+random(f)*(range[1]-range[0]))*f.temper;
        }
        if(f.clock<=0 || (!f.passage && Math.hypot(f.tx-f.x,f.ty-f.y)<f.length)) {
            f.mode=random(f)<.42?'explore':'school';f.clock=9+random(f)*18;
            f.tx=55+random(f)*1330;f.ty=55+random(f)*850;
            f.depthTarget=random(f)<.22?.78+random(f)*.17:.06+random(f)*.58;
            if(!adult&&!f.passage&&random(f)<.12){f.passage=1;f.direction=f.x<1030?1:-1;f.routeClock=0;}
        }
        var exploring=adult||f.mode==='explore';
        var tx=exploring?f.tx:720+440*Math.sin(t*.018+i*.05);
        var ty=exploring?f.ty:480+300*Math.cos(t*.022+i*.05);
        if(f.passage) {
            f.routeClock+=dt;f.depthTarget=.915;
            var entry=1030-f.direction*240;
            if(f.passage===1) {
                tx=entry;ty=700;
                // Approach from outside the opening; the final approach is already aligned.
                if((f.x-entry)*f.direction>-60&&Math.abs(f.y-700)<28&&
                   Math.abs(angle(f.heading-(f.direction>0?0:Math.PI)))<.38&&Math.abs(f.depth-.915)<.025)f.passage=2;
            }
            if(f.passage===2){tx=f.x+f.direction*100;ty=700;if((f.x-1030)*f.direction>180){f.passage=0;f.clock=0;}}
            if(f.routeClock>130){f.passage=0;f.clock=0;}
        }
        var dx=tx-f.x,dy=ty-f.y,d=Math.max(1,Math.hypot(dx,dy));
        var ax=dx/d*.48,ay=dy/d*.48,n=0,cx=0,cy=0,hx=0,hy=0;
        for(var j=0;j<fish.length;j++) {
            if(i===j)continue;
            var o=fish[j],sx=f.x-o.x,sy=f.y-o.y,dist=Math.max(1,Math.hypot(sx,sy));
            var safe=(f.length+o.length)*.33,depthGap=Math.abs(f.depth-o.depth);
            if(dist<safe*1.6&&depthGap<.19) {
                var vertical=1-depthGap/.19;
                var repel=(safe*1.6-dist)/safe*1.3*vertical*vertical;
                ax+=sx/dist*repel;ay+=sy/dist*repel;
            }
            if(!adult&&j>=2&&dist<230){n++;cx+=o.x;cy+=o.y;hx+=Math.cos(o.heading);hy+=Math.sin(o.heading);}
        }
        if(n){var social=exploring?.055:.4;ax+=social*(hx/n+(cx/n-f.x)/220);ay+=social*(hy/n+(cy/n-f.y)/220);}
        // Low-frequency wandering changes a course gradually, not on every tail stroke.
        ax+=.065*Math.sin(t*.13+i*2.1);ay+=.065*Math.cos(t*.11+i*1.3);
        var obstacles=bed.slice();
        if(f.passage!==2)obstacles.push({x:clamp(f.x,955,1105),y:700,r:65,top:.81,tube:true});
        var nextDepth=f.depthTarget;
        obstacles.forEach(function(o){
            var sx=f.x-o.x,sy=f.y-o.y,dist=Math.max(1,Math.hypot(sx,sy));
            var safe=o.r+f.length*.22;
            // Prevent descent into a solid even when already directly above it.
            if(dist<safe+30)nextDepth=Math.min(nextDepth,o.top-.085);
            if(f.depth<o.top-.10)return;
            var ahead=Math.max(50,f.speed*2.8+f.length*.5);
            var px=f.x+Math.cos(f.heading)*ahead-o.x,py=f.y+Math.sin(f.heading)*ahead-o.y;
            var pd=Math.max(1,Math.hypot(px,py));
            if(pd<safe+70){var rep=(safe+70-pd)/80;ax+=px/pd*rep;ay+=py/pd*rep;}
            if(dist<safe+55){var rep=(safe+55-dist)/60;ax+=sx/dist*rep*1.8;ay+=sy/dist*rep*1.8;}
        });
        if(f.passage===1&&Math.abs(f.y-700)<100&&(f.x-(1030-f.direction*240))*f.direction>-85){
            ax=f.direction*.9;ay=clamp((700-f.y)/90,-.6,.6);
        }
        if(f.passage===2){ax=f.direction;ay=clamp((700-f.y)/55,-.45,.45);}
        // Curved bank approach. No clamping, teleporting or position correction.
        var nx=f.x+Math.cos(f.heading)*(f.length*.95+f.speed*3.0),ny=f.y+Math.sin(f.heading)*(f.length*.95+f.speed*3.0);
        ax+=Math.max(0,170-nx)/85-Math.max(0,nx-1270)/85;
        ay+=Math.max(0,170-ny)/85-Math.max(0,ny-790)/85;
        var error=angle(Math.atan2(ay,ax)-f.heading);
        // Keep the chosen side of a U-turn across the +/-pi boundary.
        // Averaging opposite signed angles otherwise cancels the turn completely.
        if(Math.abs(error)>2.4&&Math.abs(f.steer)>1.3&&error*f.steer<0)error+=Math.sign(f.steer)*6.283185307;
        error=clamp(error,-Math.PI,Math.PI);
        f.steer+=(error-f.steer)*Math.min(1,dt*1.5);
        // Fin-assisted low-speed turning stays smooth; faster turns scale with body length.
        var maxTurn=Math.min(adult?.30:.48,Math.max(adult?.14:.18,f.speed/(f.length*.85)));
        var wanted=clamp(f.steer*.65,-maxTurn,maxTurn);
        f.yawRate+=clamp(wanted-f.yawRate,-(adult?.12:.24)*dt,(adult?.12:.24)*dt);
        f.heading+=f.yawRate*dt;
        var curvature=clamp(f.yawRate*f.length/Math.max(10,f.speed),-1,1);
        f.turn+=(curvature-f.turn)*Math.min(1,dt*2.2);
        // Independent stroke/coast envelopes. Tail motion relaxes between powered strokes.
        var cycle=6.8+(i%5)*.55,stroke=.5+.5*Math.cos(f.strokeClock*6.283/cycle);
        var drive=f.pace==='cruise'?.18+.32*stroke:f.pace==='slow'?.10:.035;
        f.effort+=(drive-f.effort)*Math.min(1,dt*2);
        var target=f.wish*(1-.18*Math.abs(f.turn));
        if(f.passage)target=f.passage===2?18:16;
        if(f.pace==='cruise')target*=.9+.16*stroke;
        f.speed+=clamp(target-f.speed,-(f.pace==='glide'?2:3)*dt,2.5*f.temper*dt);
        f.x+=Math.cos(f.heading)*f.speed*dt;f.y+=Math.sin(f.heading)*f.speed*dt;
        f.phase+=dt*6.283*(.27+f.speed/f.length*.48)*(.55+.45*f.effort);
        var verticalGoal=clamp((nextDepth-f.depth)*.45,-.022,.022);
        f.vertical+=clamp(verticalGoal-f.vertical,-.015*dt,.015*dt);
        f.depth+=f.vertical*dt;f.pitch+=(f.vertical*3-f.pitch)*dt*2;
        f.roll+=(f.turn*.16+Math.sin(t*.27+i)*.018-f.roll)*dt*1.5;
        return f;
    });
}
