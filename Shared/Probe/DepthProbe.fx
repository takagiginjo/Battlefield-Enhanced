#include "ReShade.fxh"

// Gughech Industries — Battlefield depth reconnaissance probe
// Diagnostic only. This shader does not modify or infer game motion data.

uniform bool GI_ShowDepth <
    ui_label = "Show linearized depth";
    ui_category = "Battlefield Probe";
> = true;

float4 GI_DepthProbePS(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    if (!GI_ShowDepth)
        return tex2D(ReShade::BackBuffer, uv);

    float depth = saturate(ReShade::GetLinearizedDepth(uv));
    return float4(depth, depth, depth, 1.0);
}

technique GI_Battlefield_DepthProbe <
    ui_label = "GI Battlefield — Depth Probe (diagnostic)";
>
{
    pass
    {
        VertexShader = PostProcessVS;
        PixelShader = GI_DepthProbePS;
    }
}
