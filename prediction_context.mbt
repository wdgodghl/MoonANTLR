// PredictionContext merging follows ANTLR 4.13.2 PredictionContextUtils.
// Copyright (c) 2012-2017 The ANTLR Project. All rights reserved.
// BSD-3-Clause: licenses/ANTLR-LICENSE.txt.

///|
fn Predictor::context_members(
  self : Predictor,
  context : Int32,
) -> Array[Int32] {
  let node = self.returns[context]
  if node.state == -2 {
    node.members
  } else {
    [context]
  }
}

///|
/// Merge equal return-state heads recursively, retaining shared parent DAGs.
/// SLL's empty context is a wildcard; LL retains it as an explicit empty path.
fn Predictor::merge_contexts(
  self : Predictor,
  left : Int32,
  right : Int32,
  full : Bool,
) -> Int32 {
  if left == right {
    return left
  }
  if !full && (left == 0 || right == 0) {
    return 0
  }
  let key = (left.min(right), left.max(right), full)
  if self.context_merges.get(key) is Some(value) {
    return value
  }
  let heads : Map[(Int32, Int32), Int32] = Map([])
  let mut empty = false
  let members = self.context_members(left).copy()
  for branch in self.context_members(right) {
    members.push(branch)
  }
  for branch in members {
    if branch == 0 {
      empty = true
      continue
    }
    let node = self.returns[branch]
    let head = (node.state, node.precedence)
    if heads.get(head) is Some(previous) {
      heads[head] = self.merge_contexts(previous, node.parent, full)
    } else {
      heads[head] = node.parent
    }
  }
  let merged : Array[Int32] = []
  for (state, precedence), parent in heads {
    merged.push(self.push(state, precedence, parent))
  }
  if empty {
    merged.push(0)
  }
  merged.sort()
  let result = if merged.length() == 1 {
    merged[0]
  } else {
    let union_key = merged.map(value => value.to_string()).join(",")
    if self.context_unions.get(union_key) is Some(value) {
      value
    } else {
      let id = self.returns.length()
      self.returns.push({
        state: -2,
        precedence: 0,
        parent: 0,
        members: merged,
      })
      self.context_unions[union_key] = id
      id
    }
  }
  self.context_merges[key] = result
  result
}

///|
fn Predictor::adaptive_merge(
  self : Predictor,
  configs : Array[AdaptiveConfig],
  full : Bool,
) -> Array[AdaptiveConfig] {
  let indices : Map[String, Int32] = Map([])
  let result : Array[AdaptiveConfig] = []
  for cfg in configs {
    let key = "\{cfg.state}:\{cfg.alt}:\{cfg.collect}:\{cfg.depth}:\{cfg.outside}:\{cfg.filter_suppressed}:" +
      cfg.semantic_key()
    if indices.get(key) is Some(index) {
      let previous = result[index]
      result[index] = {
        ..previous,
        context: self.merge_contexts(previous.context, cfg.context, full),
      }
    } else {
      indices[key] = result.length()
      result.push(cfg)
    }
  }
  result
}
