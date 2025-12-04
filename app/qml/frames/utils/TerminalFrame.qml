import QtQuick 2.2
import QtGraphicalEffects 1.0

import "qrc:/utils.js" as Utils

Item{
    id: framecontainer

    property int textureWidth: parent ? parent.width / appSettings.windowScaling : 100
    property int textureHeight: parent ? parent.height / appSettings.windowScaling : 100

    property int addedWidth
    property int addedHeight
    property int borderLeft
    property int borderRight
    property int borderTop
    property int borderBottom
    property string imageSource
    property string normalsSource

    //Values used to displace the texture in the screen
    property real displacementLeft
    property real displacementTop
    property real displacementRight
    property real displacementBottom

    property real staticDiffuseComponent: 0.7
    property real dinamycDiffuseComponent: 1.0

    BorderImage{
        id: frameimage
        anchors.centerIn: parent
        width: textureWidth + addedWidth
        height: textureHeight + addedHeight

        border.bottom: borderBottom
        border.top: borderTop
        border.left: borderLeft
        border.right: borderRight

        source: imageSource
        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    BorderImage{
        id: framenormals
        anchors.fill: frameimage

        border.bottom: borderBottom
        border.top: borderTop
        border.left: borderLeft
        border.right: borderRight

        source: normalsSource
        horizontalTileMode: BorderImage.Stretch
        verticalTileMode: BorderImage.Stretch
    }

    ShaderEffectSource{
        id: framesource
        sourceItem: frameimage
        hideSource: true
        textureSize: Qt.size(framecontainer.width, framecontainer.height)
        visible: false
    }

    ShaderEffectSource{
        id: framesourcenormals
        sourceItem: framenormals
        hideSource: true
        textureSize: Qt.size(framecontainer.width, framecontainer.height)
        visible: false
    }

    // Frame with lighting effect
    ShaderEffect {
        id: staticLight
        property var source: framesource
        property var normals: framesourcenormals
        property real screenCurvature: appSettings.screenCurvature * appSettings.screenCurvatureSize
        property size curvature_coefficients: Qt.size(width / framecontainer.width, height / framecontainer.height)
        property real ambientLight: appSettings.ambientLight * 0.9 + 0.1
        property color fontColor: appSettings.fontColor
        property color backgroundColor: appSettings.backgroundColor
        property color reflectionColor: Utils.mix(fontColor, backgroundColor, 0.2)
        property real diffuseComponent: staticDiffuseComponent

        anchors.centerIn: parent
        width: framecontainer.width + (addedWidth / textureWidth) * framecontainer.width
        height: framecontainer.height + (addedHeight / textureHeight) * framecontainer.height

        blending: true

        fragmentShader: "
            uniform highp sampler2D normals;
            uniform highp sampler2D source;
            uniform lowp float screenCurvature;
            uniform highp vec2 curvature_coefficients;
            uniform lowp float ambientLight;
            uniform highp float qt_Opacity;
            uniform lowp vec4 reflectionColor;
            uniform lowp float diffuseComponent;

            varying highp vec2 qt_TexCoord0;

            vec2 distortCoordinates(vec2 coords){
                vec2 cc = (coords - vec2(0.5)) * curvature_coefficients;
                float dist = dot(cc, cc) * screenCurvature;
                return (coords + cc * (1.0 + dist) * dist);
            }

            void main(){
                vec2 coords = distortCoordinates(qt_TexCoord0);
                vec4 txtColor = texture2D(source, coords);
                vec4 txtNormal = texture2D(normals, coords);

                vec3 normal = normalize(txtNormal.rgb * 2.0 - 1.0);
                vec2 lightDirection = normalize(vec2(0.5, 0.5) - coords);
                float dotProd = dot(normal, vec3(lightDirection, 0.0)) * diffuseComponent * txtNormal.a;

                vec3 finalColor = mix(reflectionColor.rgb * dotProd, txtColor.rgb, ambientLight);
                gl_FragColor = vec4(finalColor, txtColor.a);
            }
        "

        onStatusChanged: if (log) console.log(log)
    }
}
