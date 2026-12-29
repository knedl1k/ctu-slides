// Recognition pipeline diagram (example content).
#import "@preview/cetz:0.5.2"
#import "../../template/ctu-slides.typ": ctu-black

#let diagram-pipeline() = cetz.canvas({
  import cetz.draw: *

  let c-blue-fill = rgb("#e6f2ff")
  let c-blue-stroke = rgb("#4d94ff")
  let c-gray-fill = luma(245)
  let c-gray-stroke = luma(150)
  let c-red-fill = rgb("#ffe6e6")
  let c-red-stroke = rgb("#ff4d4d")
  let c-disc-fill = luma(250)
  let c-disc-stroke = luma(180)
  let c-green-fill = rgb("#e6ffe6")
  let c-green-stroke = rgb("#008000")
  
  let group-fill = rgb("#f2f7ff") 

  let data-box(body) = box(fill: c-blue-fill, stroke: 1.2pt + c-blue-stroke, inset: 5pt, body)
  let process-box(body) = box(fill: c-gray-fill, stroke: 1.2pt + c-gray-stroke, inset: 5pt, radius: 5pt, body)
  let model-box(body) = box(fill: c-red-fill, stroke: 1.2pt + c-red-stroke, inset: 5pt, radius: 5pt, body)
  let disc-box(body) = box(fill: c-disc-fill, stroke: (paint: c-disc-stroke, dash: "dashed", thickness: 1.2pt), inset: 5pt, radius: 5pt, body)
  let out-box(body) = box(fill: c-green-fill, stroke: 1.2pt + c-green-stroke, inset: 5pt, body)
  let db-box(body) = box(fill: c-blue-fill, stroke: 1.2pt + c-blue-stroke, inset: 5pt, radius: 15pt, body)

  let draw-node(name, pos, box-type, content-body) = {
    content(pos, box-type(align(center, content-body)), name: name)
  }

  let group-style = (
    stroke: (paint: c-blue-stroke, dash: "dashed", thickness: 1.2pt),
    fill: group-fill,
    radius: 10pt
  )

  rect((2.2, 2.4), (12.5, 0), name: "prep_group", ..group-style)
  rect((13.0, 2.4), (24.5, 0), name: "model_group", ..group-style)
  rect((11.3, -1.6), (18.2, -3.8), name: "match_group", ..group-style)

  content((12.5, 2.7), text(weight: "bold", size: 12pt)[Phase 1: Feature Extraction], name: "phase1")
  content((7.3, 2), text(weight: "bold", size: 10pt)[Preprocessing], name: "prep_lbl")
  content((18.7, 2), text(weight: "bold", size: 10pt)[MTGReconModel], name: "model_lbl")
  content((14.7, -3.5), text(weight: "bold", size: 10pt)[Matching Engine], name: "match_lbl")
  content((4.0, -3.5), text(weight: "bold", size: 12pt)[Phase 2: Similarity Matching], name: "phase2")

  draw-node("opencv", (4, 4.5), process-box, [OpenCV \ Card Extraction])
  draw-node("raw_cam", (9, 4.5), data-box, [Raw Camera Photo #image("../images/card-raw.jpg", width: 1.5cm)])
  content((4, 5.8), text(weight: "bold", size: 12pt)[Phase 0: Localization], name: "phase0")

  draw-node("img", (0, 1), data-box, [Query Image $bold(I)_q in cal(I)$ #image("../images/card-cropped.jpg", width: 1.5cm)])
  draw-node("prep1", (4, 1), process-box, [Aspect-Preserving \ Resize])
  draw-node("prep2", (7.5, 1), process-box, [$512 times 512$ px \ padding])
  draw-node("prep3", (10.8, 1), process-box, [Normalize])
  draw-node("resnet", (14.5, 1), process-box, [ResNet-50 \ Backbone])
  draw-node("embed", (18.0, 1), model-box, [Embedding \ Head])
  draw-node("arcface", (22.5, 1), disc-box, [#text(fill: luma(120))[ArcFace Head \ (logits $bold(W)^T bold(x)_q$)]])
  
  content((22.5, 1.8), text(fill: red.darken(10%), size: 8pt, weight: "bold")[discarded \@ inference], name: "arcface_lbl")

  draw-node("raw_emb", (0, -2.5), data-box, [Raw Embedding \ $bold(v)_q in RR^d$])
  draw-node("l2", (4, -2.5), process-box, [$L_2$ Normalization \ $bold(x)_q = bold(v)_q / norm(bold(v)_q)$])
  draw-node("q_vec", (8, -2.5), data-box, [Query Vector \ $bold(x)_q = f(bold(I)_q)$])
  draw-node("sim", (13, -2.5), process-box, [Cosine Similarity \ $bold(s) = bold(x)_q bold(D)^T$])
  draw-node("topk", (16.5, -2.5), process-box, [Top-$k$ Result \ $arg max(bold(s))$])
  draw-node("out", (21, -2.5), out-box, [Recognized Card $hat(y)$ #image("../images/card-clean.jpg", width: 1.5cm)])
  draw-node("db", (13, -5), db-box, [Gallery Embeddings \ $bold(D) in RR^(N times d)$])

  let arr = (end: ">", fill: c-blue-stroke)
  let arr-gray = (end: ">", fill: c-gray-stroke)
  let arr-black = (end: ">", fill: luma(100))

  line("raw_cam.west", "opencv.east", mark: arr-black, stroke: 1.2pt + luma(100))
  line("opencv.west", (0, 4.5), "img.north", mark: arr-black, stroke: 1.2pt + luma(100))
  content((1.2, 4.7), text(size: 10pt)[cropped], name: "cropped")

  line("img.east", "prep1.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("prep1.east", "prep2.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("prep2.east", "prep3.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("prep3.east", "resnet.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("resnet.east", "embed.west", mark: arr, stroke: 1.2pt + c-blue-stroke)

  line("embed.east", "arcface.west", mark: arr-gray, stroke: (paint: c-gray-stroke, dash: "dashed", thickness: 1.2pt))
  content((20.2, 1.3), text(size: 10pt)[$bold(v)_q$], name: "vq")

  line("raw_emb.east", "l2.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("l2.east", "q_vec.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("q_vec.east", "sim.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("sim.east", "topk.west", mark: arr, stroke: 1.2pt + c-blue-stroke)
  line("topk.east", "out.west", mark: arr, stroke: 1.2pt + c-blue-stroke)

  line("db.north", "sim.south", mark: arr, stroke: 1.2pt + c-blue-stroke)

  line("embed.south", (18, -1), (0, -1), "raw_emb.north", mark: arr, stroke: (paint: c-blue-stroke, dash: "dashed", thickness: 1.2pt))
  content((9, -0.8), text(size: 10pt)[Forward Pass Output], name: "fwd")
})