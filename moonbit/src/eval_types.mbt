///|
pub enum EvalMetric {
  Exact
  Contains
}

///|
pub struct EvalBudgetPatch {
  max_steps : Int32?
  max_sub_calls : Int32?
  max_depth : Int32?
  max_prompt_read_chars : Int32?
}

///|
pub struct EvalCase {
  id : String
  prompt : String
  query : String
  expected : String
  metric : EvalMetric
  tags : Array[String]
  budget : EvalBudgetPatch?
}

///|
pub enum RLMProfile {
  Pure
  Hybrid
}
