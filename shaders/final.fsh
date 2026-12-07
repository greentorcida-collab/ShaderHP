#version 120

varying vec2 texcoord;
uniform sampler2D colortex0;

void main() {
    vec3 c = texture2D(colortex0, texcoord).rgb;

    // saturasi + kontras ringan
    float l = dot(c, vec3(0.299, 0.587, 0.114));
    c = mix(vec3(l), c, 1.2);
    c = (c - 0.5) * 1.08 + 0.5;

    gl_FragColor = vec4(c, 1.0);
}
