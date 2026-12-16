Shader "Custom/Hologram
"
{
    Properties
    {
        _MainTex ("Main Texture", 2D) = "white" {}
        _LineColor("Line Color", Color) = (0, 1, 1, 1)
        _FresnelColor("Fresnel Color", Color) = (0, 0.8, 1 ,1)
        _RimIntensity("Rim Intensity", Float) =1.5
        _FresenelPower ("Fresenel Power", Range(1,5)) = 2.0
        _LineSpeed ("Line Speed",Float) = 1.0
        _LineFrequency("line Frequency", Float) =10.0
        _Transparency("Transparency", Range(0,1) = 0.5)
    }

    SubShader
    {
        Tags { "RenderType" = "Opaque" "RenderPipeline" = "UniversalPipeline" }

        Pass
        {
            HLSLPROGRAM

            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
                float2 uv : TEXCOORD0;
            };

            TEXTURE2D(_BaseMap);
            SAMPLER(sampler_BaseMap);

            CBUFFER_START(UnityPerMaterial)
                half4 _BaseColor;
                float4 _BaseMap_ST;
            CBUFFER_END

            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                OUT.positionHCS = TransformObjectToHClip(IN.positionOS.xyz);
                OUT.uv = TRANSFORM_TEX(IN.uv, _BaseMap);
                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                half4 color = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, IN.uv) * _BaseColor;
                return color;
            }
            ENDHLSL
        }
    }
}
