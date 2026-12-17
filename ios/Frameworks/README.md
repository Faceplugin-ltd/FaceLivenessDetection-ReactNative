# Engine frameworks

This plugin launches the **native** liveness screens, so it links the same engine the native iOS
app embeds. One bundle belongs here and it is not in git:

| Bundle | What it is |
| ------ | ---------- |
| `facerecognitionsdk.xcframework` | The engine |

Get it from the
[Face-Recognition-LivenessDetection-iOS](https://github.com/Faceplugin-ltd/FaceRecognition-LivenessDetection-iOS)
release, or copy it from that repository's checkout, then run `pod install` in `example/ios`.

`pod install` fails if it is absent, so a missing engine is reported
before the build rather than as a link error.
