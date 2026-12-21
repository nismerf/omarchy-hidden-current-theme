// Petals travel above the surface in world coordinates, then settle into its current.
function initial(){return {seed:72091,next:.7,gustClock:1,gustAge:99,gustLength:5,gustPower:0,wind:.08,bend:0,petals:[],splashes:[],released:0,serial:0};}
function random(s){s.seed=(1664525*s.seed+1013904223)>>>0;return s.seed/4294967296;}
function perspective(height){return 10/(10-height);}
function project(p){var k=perspective(p.height);return {x:720+(p.x-720)*k,y:480+(p.y-480)*k,scale:k};}
// Flower centres on branch.png, in the same reference space as the water shader.
var blossoms=[[.20,.035],[.177,.092],[.348,.169],[.389,.153],[.422,.23],[.135,.268],[.064,.135],[.075,.214],[.247,.021]];
function release(s){
    var overhead=random(s)<.38,height=overhead?2.5+random(s)*1.3:1.05+random(s)*.5;
    var sx,sy;
    if(overhead){sx=50+random(s)*1320;sy=-22-random(s)*25;}
    else {
        var a=blossoms[Math.floor(random(s)*blossoms.length)];
        var flex=Math.min(1,Math.max(0,(a[0]-.04)/.44));
        sx=(a[0]+.002*s.bend*flex)*1440+(random(s)-.5)*13;
        sy=(a[1]+.006*s.bend*flex)*960+(random(s)-.5)*13;
    }
    var k=perspective(height);
    return {id:++s.serial,origin:overhead?'above':'branch',sourceX:sx,sourceY:sy,
        x:720+(sx-720)/k,y:480+(sy-480)/k,height:height,descent:0,
        terminal:.28+random(s)*.23,age:0,waterAge:0,landed:false,life:55+random(s)*35,
        vx:8+random(s)*9,vy:4+random(s)*7,phase:random(s)*6.283,
        spin:random(s)*6.283,spinRate:(random(s)-.5)*1.5,tilt:(random(s)-.5)*1.5,
        size:3.2+random(s)*2.2,hue:random(s)};
}
function step(old,t,dt){
    var s=Object.assign({},old);s.petals=[];s.splashes=[];s.released=0;s.gustClock-=dt;s.gustAge+=dt;
    if(s.gustClock<=0){s.gustLength=4+random(s)*5;s.gustPower=.5+random(s)*.5;s.gustAge=0;s.gustClock=s.gustLength+5+random(s)*13;}
    var envelope=s.gustAge<s.gustLength?Math.pow(Math.sin(Math.PI*s.gustAge/s.gustLength),2):0;
    s.wind=.08+s.gustPower*envelope;
    s.bend=.12*Math.sin(t*.48)+s.wind*Math.sin(t*.65+.4);
    s.next-=dt*Math.max(0,s.wind-.22)*2.2;
    if(s.next<=0){s.next=.35+random(s)*.65;s.petals.push(release(s));s.released=1;}
    old.petals.forEach(function(o){
        var p=Object.assign({},o);p.age+=dt;if(p.age>p.life)return;
        if(!p.landed){
            // Drag-limited descent accelerates gently; flutter rocks the petal edge-on.
            p.descent+=(p.terminal-p.descent)*(1-Math.exp(-dt*7));
            p.height=Math.max(0,p.height-p.descent*dt*(.88+.12*Math.sin(p.age*3+p.phase)));
            var airX=10+28*s.wind+9*Math.sin(p.age*2.4+p.phase);
            var airY=9+9*s.wind+7*Math.cos(p.age*1.8+p.phase);
            p.vx+=(airX-p.vx)*(1-Math.exp(-dt*1.3));p.vy+=(airY-p.vy)*(1-Math.exp(-dt*1.3));
            p.tilt=1.55*Math.sin(p.age*(2.5+p.hue)+p.phase);
            p.spin+=dt*(p.spinRate+.7*Math.sin(p.age*1.5+p.phase));
            if(p.height===0){p.landed=true;p.waterAge=0;
                s.splashes.push({x:p.x,y:p.y,born:t,angle:0,strength:.045,size:p.size,depth:0,petal:true});}
        } else {
            p.waterAge+=dt;
            var flowX=2+3*Math.sin(p.y*.009+t*.11)+s.wind*1.8;
            var flowY=1+3*Math.cos(p.x*.007-t*.09);
            // Keep horizontal velocity continuous as water drag catches the falling petal.
            p.vx+=(flowX-p.vx)*(1-Math.exp(-dt*2.4));p.vy+=(flowY-p.vy)*(1-Math.exp(-dt*2.4));
            p.tilt*=Math.exp(-dt*4);
            p.spin+=dt*.10*Math.sin(t*.45+p.phase);
        }
        p.x+=p.vx*dt;p.y+=p.vy*dt;
        if(p.x>-180&&p.x<1620&&p.y>-180&&p.y<1120)s.petals.push(p);
    });return s;
}
