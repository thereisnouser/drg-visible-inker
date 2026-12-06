# Material prototype

The HLSL file is the body of a UE4 Custom expression (Float3 output), not a standalone shader. Supply UE material Time, TextureCoordinate (float2), Fresnel output (exponent 3.0), and scalar parameters CycleDuration=4, SpatialFrequency=1, Saturation=0.9, BaseGlow=0.6, RimGlow=2.0.

Add the returned RGB to the original Emissive Color if the asset strategy permits it. The original material's other outputs should remain unchanged. UV seams and material sharing must be checked. This file has not been compiled in UE4.
