// Sunset waves
// Change a number. Watch it move.
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
  vec2 uv = fragCoord / iResolution.xy;

  vec3 sun = vec3(0, 0.6, 0.2);
  vec3 sky = vec3(0.1, 0, 0.2);

  float t = iTime * 0.9;
  float bend = sin(uv.x * 0.8) * 0.9;
  float h = uv.y + bend;

  vec3 col = mix(sun, sky, smoothstep(0.6, 0.9, h));
  col *= 0.8 + 0.2 * sin(h * 60.0 - t * 4.0);
  fragColor = vec4(col, 1.0);
}
