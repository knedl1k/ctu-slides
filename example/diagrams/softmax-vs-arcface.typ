// Softmax vs. ArcFace geometric interpretation (example content).
#import "@preview/cetz:0.5.2"
#import "../../template/ctu-slides.typ": ctu-black, ctu-red

#let academic-blue = rgb("#0055A4")
#let academic-red = ctu-red
#let margin-gray = rgb("#DCDCDC")

#let diagram-softmax() = cetz.canvas(length: 4cm, {
  import cetz.draw: *
  let pol(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let O = (0, 0)
  
  let axis-style = (stroke: 1.8pt + luma(150), mark: (end: ">", fill: luma(150)))
  let w1-style = (stroke: 2.2pt + academic-blue, mark: (end: ">", fill: academic-blue))
  let w2-style = (stroke: 2.2pt + academic-red, mark: (end: ">", fill: academic-red))
  let x-style = (stroke: 1.8pt + luma(50), mark: (end: ">", fill: luma(50)))
  let bound-style = (stroke: (paint: luma(100), dash: "dashed", thickness: 1.2pt))
  
  line((-0.2, 0), (1.8, 0), ..axis-style)
  line((0, -0.2), (0, 1.8), ..axis-style)
  
  line(O, pol(1.4, 30deg), ..w1-style)
  content(pol(1.45, 30deg), text(fill: academic-blue)[$bold(w)_1$], anchor: "west")
  
  line(O, pol(1.2, 130deg), ..w2-style)
  content(pol(1.25, 130deg), text(fill: academic-red)[$bold(w)_2$], anchor: "east")
  
  line(O, pol(1.8, 80deg), ..bound-style)
  content(pol(1.85, 80deg), text(size: 16pt)[Decision Boundary], anchor: "south-west")
  
  line(O, pol(1.1, 60deg), ..x-style)
  content(pol(1.15, 60deg), text(fill: ctu-black)[$bold(x)_i$], anchor: "south-west")
  
  cetz.angle.angle(O, pol(1, 30deg), pol(1, 60deg), label: text(size: 16pt)[$theta_{1,i}$], radius: 0.5, label-radius: 0.65)
  
  let class1 = ((1.0, 20), (1.3, 35), (0.8, 25), (1.5, 40), (1.1, 15), (0.9, 30), (1.2, 10))
  for (r, a) in class1 {
    circle(pol(r, a * 1deg), radius: 2.5pt, fill: academic-blue, stroke: none)
  }
  
  let class2 = ((1.1, 120), (0.9, 135), (1.4, 125), (1.0, 140), (1.2, 115), (0.8, 130), (1.3, 145))
  for (r, a) in class2 {
    circle(pol(r, a * 1deg), radius: 2.5pt, fill: academic-red, stroke: none)
  }
})

#let diagram-arcface() = cetz.canvas(length: 3cm, {
  import cetz.draw: *
  let pol(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let O = (0, 0)
  let R = 1.5
  
  arc((0.86, 1.24), start: 55deg, stop: 105deg, radius: R, mode: "PIE", fill: margin-gray, stroke: none)
  
  circle(O, radius: R, stroke: 1.2pt + ctu-black)
  content(pol(R + 0.2, 70deg), text(size: 16pt)[Hypersphere], anchor: "north-west")
  
  line(O, pol(R, 55deg), stroke: 0.8pt + ctu-black)
  line(O, pol(R, 105deg), stroke: 0.8pt + ctu-black)
  line(O, pol(R, 80deg), stroke: (paint: luma(150), dash: "dashed", thickness: 0.8pt))
  
  let w1-style = (stroke: 2.2pt + academic-blue, mark: (end: ">", fill: academic-blue))
  let w2-style = (stroke: 2.2pt + academic-red, mark: (end: ">", fill: academic-red))
  
  line(O, pol(R, 30deg), ..w1-style)
  content(pol(R + 0.1, 30deg), text(fill: academic-blue)[$bold(w)_1$], anchor: "west")
  
  line(O, pol(R + 0.05, 130deg), ..w2-style)
  content(pol(R + 0.15, 130deg), text(fill: academic-red)[$bold(w)_2$], anchor: "east")
  
  cetz.angle.angle(O, pol(1, 30deg), pol(1, 55deg), label: text(fill: academic-blue, size: 16pt)[$m$], radius: 1.2, label-radius: 1.3, mark: (start: ">", end: ">", scale: 1.5, fill: academic-blue), stroke: academic-blue)
  
  cetz.angle.angle(O, pol(1, 105deg), pol(1, 130deg), label: text(fill: academic-red, size: 16pt)[$m$], radius: 1.2, label-radius: 1.3, mark: (start: ">", end: ">", scale: 1.5, fill: academic-red), stroke: academic-red)
  
  let angles1 = (28, 29, 27, 32, 25, 35, 30, 22, 38)
  for a in angles1 {
    circle(pol(R, a * 1deg), radius: 2.5pt, fill: academic-blue, stroke: none)
  }
  
  let angles2 = (128, 132, 125, 135, 125, 120, 130, 130, 122, 138)
  for a in angles2 {
    circle(pol(R, a * 1deg), radius: 2.5pt, fill: academic-red, stroke: none)
  }
  
  content(pol(R * 0.6, 80deg), align(center)[#text(size: 16pt)[Margin\ Gap]], angle: -10deg)
})