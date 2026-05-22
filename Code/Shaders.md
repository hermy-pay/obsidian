https://thebookofshaders.com/
Shaders are run by the GPU
each thread is blind and memoryless


``` C
// Author:
// Title:

#ifdef GL_ES
precision mediump float;
#endif

uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;

void main() {
    vec2 st = gl_FragCoord.xy/u_resolution.xy;
    st.x *= u_resolution.x/u_resolution.y;

    vec3 color = vec3(0.);
    color = vec3(st.x,st.y,abs(sin(u_time)));

    gl_FragColor = vec4(color,1.0);
}
```

- Shaders have a single function main 
- Final pixel color is defined by `gl_FragColor` reserved global variable
- Built in types and variables : vec2, vec3, float, int , bool
- Vec 4 is for RGBA and is normalized 0->1
- Macros with # `#idef`
- Make sure you add float precision to shaders

## Uniforms
The CPU can send data to all threads in read only mod

These inputs are called `uniform` and come in most of the supported types: `float`, `vec2`, `vec3`, `vec4`, `mat2`, `mat3`, `mat4`, `sampler2D` and `samplerCube`. Uniforms are defined with the corresponding type at the top of the shader right after assigning the default floating point precision.

```glsl
#ifdef GL_ES
precision mediump float;
#endif

uniform vec2 u_resolution;  // Canvas size (width,height)
uniform vec2 u_mouse;       // mouse position in screen pixels
uniform float u_time;       // Time in seconds since load
```

