// UE4 Custom node body, output type CMOT Float3
// Inputs: Time, UV (float2), CycleDuration, SpatialFrequency,
// Saturation, BaseGlow, RimGlow, Fresnel (scalar)
float phase = frac(Time / max(CycleDuration, 0.001) + UV.x * SpatialFrequency);

// Smooth RGB color cycle
float3 rainbow = 0.5 + 0.5 * cos(6.28318530718 * phase + float3(0.0, 4.18879020479, 2.09439510239));
rainbow = lerp(float3(1.0, 1.0, 1.0), rainbow, saturate(Saturation));

// Boost the glow at grazing angles
float intensity = max(BaseGlow, 0.0) + max(RimGlow, 0.0) * saturate(Fresnel);
return rainbow * intensity;
