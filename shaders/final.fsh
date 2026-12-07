#version 120

varying vec2 texcoord;
uniform sampler2D colortex0;

void main() {
    vec3 c = texture2D(colortex0, texcoord).rgb;

    float l = dot(c, vec3(0.299, 0.587, 0.114));
    c = mix(vec3(l), c, 1.15);
    c = (c - 0.5) * 1.06 + 0.5;
    c *= vec3(1.03, 1.0, 0.96);

    vec2 d = texcoord - 0.5;
    c *= 1.0 - dot(d, d) * 0.35;

    gl_FragColor = vec4(c, 1.0);
}
