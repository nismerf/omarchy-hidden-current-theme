// Top-down vector anatomy, head at +X. Coordinates are fractions of fish length.
function draw(c,f,t) {
    var roll=f.roll;
    // Integrate a flexible spine at fixed segment lengths. The head leads;
    // the trunk curves into the turn and the swimming wave travels rearward.
    function headingAt(r) {
        var envelope=Math.pow(Math.max(0,r),.85);
        return -f.turn*1.25*r + Math.sin(f.phase-r*6.3)*(.16+.32*f.effort)*envelope;
    }
    function p(x,y) {
        var distance=.46-x,steps=Math.max(1,Math.ceil(Math.abs(distance)*40));
        var ds=distance/steps,px=.46,py=0;
        for(var j=0;j<steps;j++) {
            var theta=headingAt((j+.5)*ds);
            px-=Math.cos(theta)*ds;py-=Math.sin(theta)*ds;
        }
        var end=headingAt(distance),w=y*Math.cos(roll);
        return [px-Math.sin(end)*w,py+Math.cos(end)*w];
    }
    function path(points,fill,stroke) {
        var q=points.map(function(v){return p(v[0],v[1]);}),n=q.length;
        c.beginPath();c.moveTo(q[0][0],q[0][1]);
        // Closed Catmull-Rom outline: rounded organic contours, no polygon edges.
        for(var i=0;i<n;i++) {
            var a=q[(i+n-1)%n],b=q[i],d=q[(i+1)%n],e=q[(i+2)%n];
            c.bezierCurveTo(b[0]+(d[0]-a[0])/6,b[1]+(d[1]-a[1])/6,
                            d[0]-(e[0]-b[0])/6,d[1]-(e[1]-b[1])/6,d[0],d[1]);
        }
        c.closePath();c.fillStyle=fill;c.fill();
    }
    function line(points,color,width) {
        c.beginPath();points.forEach(function(v,i){var q=p(v[0],v[1]);if(i)c.lineTo(q[0],q[1]);else c.moveTo(q[0],q[1]);});
        c.strokeStyle=color;c.lineWidth=width;c.stroke();c.lineWidth=.005;
    }
    var ink='#23333a';
    var base=c.createLinearGradient(0,-.12,0,.12);
    base.addColorStop(0,f.id===1?'#907649':'#738b8c');
    base.addColorStop(.38,f.id===1?'#f4d991':'#f5ecdb');
    base.addColorStop(.57,f.id===1?'#ddba77':'#d6dbd1');
    base.addColorStop(1,'#506e75');
    var patch=f.id%3===0?'#d96748':f.id%3===1?'#bb8044':'#679ca6';
    c.lineJoin='round';c.lineCap='round';c.lineWidth=.005;
    // Paired pectorals immediately behind gills, smaller pelvic fins farther aft.
    [-1,1].forEach(function(s){
        var fan=1+.12*Math.sin(t*3+f.id+s)+s*roll*.35;
        path([[.22,s*.065],[.15,s*.15*fan],[.055,s*.205*fan],[.025,s*.17*fan],[.08,s*.075]],'rgba(172,195,183,0.65)',ink);
        for(var k=0;k<3;k++)line([[.18,s*.075],[.045+k*.035,s*(.16-k*.012)*fan]],'#718f8d',.003);
        path([[-.16,s*.055],[-.23,s*.12],[-.30,s*.105],[-.25,s*.04]],'rgba(159,182,171,0.55)',ink);
    });
    // Forked caudal fin, attached to a narrow muscular peduncle.
    path([[-.32,-.026],[-.48,-.13],[-.53,-.11],[-.47,0],[-.53,.11],[-.48,.13],[-.32,.026]],'rgba(195,205,180,0.65)',ink);
    [-1,1].forEach(function(s){for(var k=0;k<3;k++)line([[-.33,0],[-.49,s*(.035+k*.03)]],'#7b9690',.003);});
    // Smooth fusiform outline with a blunt snout, broad shoulders and tapered tail base.
    var top=[[.46,0],[.451,-.034],[.42,-.057],[.35,-.079],[.25,-.097],[.12,-.099],[0,-.086],[-.13,-.065],[-.24,-.039],[-.34,-.024]];
    var outline=top.concat(top.slice(1).reverse().map(function(v){return [v[0],-v[1]];}));
    path(outline,base,ink);
    c.save();c.clip();
    var ridge=roll*.07;
    path([[.38,-.07],[.25,-.09],[.21,-.03],[.26,.04],[.36,.035]],patch);
    path([[.13,-.10],[-.015,-.085],[-.06,-.02],[.02,.06],[.12,.055],[.17,.005]],patch);
    path([[-.13,-.06],[-.23,-.04],[-.27,.02],[-.16,.05],[-.08,.005]],patch);
    if(f.id%3===0)path([[.18,.02],[.10,.04],[.06,.08],[.19,.09]],'#344a50');
    var shading=c.createLinearGradient(0,-.12,0,.12);
    shading.addColorStop(0,'rgba(8,38,48,0.35)');
    shading.addColorStop(.4,'rgba(255,245,213,0.10)');
    shading.addColorStop(.6,'rgba(10,35,42,0)');
    shading.addColorStop(1,'rgba(8,38,48,0.45)');
    c.fillStyle=shading;c.fillRect(-.7,-.7,1.4,1.4);
    c.fillStyle='rgba(15,49,65,'+(f.depth*.66)+')';
    c.fillRect(-.7,-.7,1.4,1.4);
    c.restore();
    // Dorsal fin is a narrow ridge from above; banking reveals a little of its side.
    path([[.12,ridge],[-.18,ridge],[-.23,ridge-.014],[-.04,ridge-.026-Math.abs(roll)*.05]],'rgba(115,147,139,0.55)',ink);
    [-1,1].forEach(function(s){
        line([[.29,s*.07],[.26,s*.055],[.25,s*.027]],'#667d76',.004);
        var eye=p(.385,s*.052);c.fillStyle=ink;c.beginPath();c.arc(eye[0],eye[1],.011,0,6.283);c.fill();
        c.fillStyle='#fff1c9';c.beginPath();c.arc(eye[0]+.002,eye[1]-.002,.003,0,6.283);c.fill();
        if(f.id<2)line([[.435,s*.028],[.458,s*.045],[.469,s*.044]],'#c4d0ba',.003);
    });
    line([[.45,-.021],[.443,0],[.45,.021]],'#667d76',.003);
}
