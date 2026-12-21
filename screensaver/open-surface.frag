#version 440
layout(location=0) in vec2 qt_TexCoord0;
layout(location=0) out vec4 fragColor;
layout(binding=1) uniform sampler2D source;
layout(binding=2) uniform sampler2D wakes;
layout(binding=3) uniform sampler2D backdrop;
layout(binding=4) uniform sampler2D branch;
layout(std140,binding=0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float timeSeconds;
    float motion;
    vec2 viewport;
    float windBend;
};
float heightAt(vec2 p,float t) {
    return sin(p.x*27.+p.y*19.-t*.8)*.46
        +sin(p.x*49.-p.y*31.+t*.57)*.24
        +sin(p.x*91.+p.y*67.-t*1.1)*.09;
}
void main() {
    vec2 uv=qt_TexCoord0;
    float t=timeSeconds*motion;
    vec2 aspect=vec2(viewport.x/viewport.y,1.);
    vec2 p=uv*aspect;
    float mask=1.;
    // Small bend toward the free tip of the branch, rooted at the left edge.
    float branchZone=(1.-smoothstep(.36,.52,uv.y))*(1.-smoothstep(.49,.61,uv.x));
    vec2 wind=vec2(.002,.006)*windBend*smoothstep(.04,.48,uv.x)*motion;
    float aspectRatio=viewport.x/viewport.y;
    vec2 cover=aspectRatio>1.5?vec2(1.,1.5/aspectRatio):vec2(aspectRatio/1.5,1.);
    vec4 bank=texture(backdrop,(uv-.5)*cover+.5);
    // Warm branch/rock pixels occlude fish; cool blue water remains transparent.
    float solid=smoothstep(.90,1.2,(bank.r+bank.g)/max(.02,bank.b*2.));
    solid*=max(branchZone,smoothstep(.78,.98,uv.x)*smoothstep(.73,.96,uv.y));
    mask*=1.-solid;
    float e=.002;
    vec2 slope=vec2(heightAt(p+vec2(e,0),t)-heightAt(p-vec2(e,0),t),
                    heightAt(p+vec2(0,e),t)-heightAt(p-vec2(0,e),t));
    vec2 pixel=1./viewport;
    vec2 wakeSlope=vec2(texture(wakes,uv+vec2(pixel.x*2.,0)).a-texture(wakes,uv-vec2(pixel.x*2.,0)).a,
                        texture(wakes,uv+vec2(0,pixel.y*2.)).a-texture(wakes,uv-vec2(0,pixel.y*2.)).a);
    // The entire submerged scene refracts, including the fish and their markings.
    vec2 refract=(slope*.023+wakeSlope*.012)*mask*motion;
    vec4 colour=texture(source,clamp(uv+refract,vec2(.001),vec2(.999)));
    float caustic=pow(max(0.,1.-abs(sin(p.x*39.+sin(p.y*27.+t*.5)+t*.33)*
                         cos(p.y*31.-sin(p.x*21.-t*.4)))),12.);
    // Two slowly drifting scales make connected pools of light on the bed.
    float fine=pow(max(0.,1.-abs(sin(p.x*63.-p.y*14.+sin(p.y*39.+t*.22))*
                           cos(p.y*48.+sin(p.x*32.-t*.18)))),18.);
    float lightPool=exp(-dot((uv-vec2(.36,.27))*vec2(1.3,.85),(uv-vec2(.36,.27))*vec2(1.3,.85))*3.);
    colour.rgb*=1.+(caustic*.10+fine*.035)*mask*lightPool;
    // Broad cool skylight preserves the dark pond while separating the middle depth.
    colour.rgb+=vec3(.009,.017,.020)*lightPool*mask;
    float shaft=.5+.5*sin(p.x*14.+p.y*3.+sin(t*.12)*.25);
    colour.rgb+=vec3(.008,.014,.017)*pow(shaft,8.)*lightPool*mask;
    // Broad, broken reflections lie ABOVE the fish. Gentle variation avoids glitter.
    float ridge=pow(max(0.,.5+.5*heightAt(p*.7+vec2(.7,.2),t*.7)),5.);
    float reflection=clamp(.025+ridge*.15,0.,.20)*mask;
    vec3 reflected=mix(vec3(.13,.25,.30),vec3(.27,.35,.42),smoothstep(.1,.9,uv.y));
    float neon=pow(max(0.,sin(p.x*8.+p.y*3.+slope.y*3.)),10.);
    reflected+=neon*vec3(.08,.035,.09);
    colour.rgb=mix(colour.rgb,reflected,reflection);
    float wake=texture(wakes,uv).a;
    colour.rgb+=vec3(.17,.27,.28)*wake*mask;
    colour=mix(colour,bank,solid);
    vec4 limb=texture(branch,(uv-wind-.5)*cover+.5);
    // Premultiplied alpha cutout moves independently; no static branch underneath.
    colour=limb+colour*(1.-limb.a);
    fragColor=colour*qt_Opacity;
}
