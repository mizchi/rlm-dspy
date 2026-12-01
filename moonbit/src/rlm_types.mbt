///|
/// Core types for MoonBit RLM runtime.

///|
pub enum RLMRole {
  System
  User
  Assistant
}

///|
pub struct RLMChatMessage {
  role : RLMRole
  content : String
}

///|
pub struct RLMBudgetState {
  max_steps : Int32
  max_sub_calls : Int32
  max_depth : Int32
  max_prompt_read_chars : Int32
  steps_used : Int32
  sub_calls_used : Int32
  depth : Int32
  prompt_read_chars_used : Int32
}

///|
pub struct RLMPromptMeta {
  prompt_id : String
  length : Int32
  preview_head : String
}

///|
pub struct RLMStdoutMeta {
  length : Int32
  preview : String
  keys : Array[String]
}

///|
pub struct RLMRootStepTrace {
  step : Int32
  prompt_meta : RLMPromptMeta
  stdout_meta : RLMStdoutMeta
}

///|
pub struct RLMReplExecTrace {
  step : Int32
  op : String
  stdout : String
  stdout_meta : RLMStdoutMeta
}

///|
pub struct RLMSubCallTrace {
  depth : Int32
  query : String
  result_meta : RLMStdoutMeta
  cached : Bool
}

///|
pub enum RLMTraceEvent {
  RootStep(RLMRootStepTrace)
  ReplExec(RLMReplExecTrace)
  SubCall(RLMSubCallTrace)
}

///|
pub enum RLMDSL {
  PromptMeta
  DocParse(String?, String?, String)
  DocSelectSection(String, String, String)
  DocTableSum(String, Json, String)
  DocSelectRows(String, Json, String?, Json?, String)
  DocProjectColumns(String, Array[Json], String, String?, Bool?)
  SlicePrompt(Int32, Int32, String)
  Find(String, Int32, String)
  ChunkNewlines(Int32, String)
  ChunkTokens(Int32, Int32?, String)
  SumCsvColumn(Int32, String?, String)
  PickWord(Int32?, String)
  CallSymbol(String, String, Json?, Json?)
  SubMap(String, String, String, Int32?, Int32?)
  ReduceJoin(String, String, String)
  Set(String, Json)
  Finalize(String)
}

///|
pub struct RLMExternalSymbolCall {
  symbol : String
  prompt : String
  prompt_id : String
  depth : Int32
  args : Json?
  input : Json?
}

///|
pub struct RLMRunOptions {
  budget : RLMBudgetState
  meta_preview_chars : Int32
  task : String?
  require_prompt_read_before_finalize : Bool
  sub_runner : ((String) -> Result[String, String])?
  symbol_runner : ((RLMExternalSymbolCall) -> Result[Json, String])?
}

///|
pub struct RLMResultPack {
  final_output : String
  trace : Array[RLMTraceEvent]
  budget : RLMBudgetState
}

///|
pub fn default_rlm_budget(
  max_steps~ : Int32 = 32,
  max_sub_calls~ : Int32 = 32,
  max_depth~ : Int32 = 4,
  max_prompt_read_chars~ : Int32 = 200000,
  depth~ : Int32 = 0,
) -> RLMBudgetState {
  {
    max_steps,
    max_sub_calls,
    max_depth,
    max_prompt_read_chars,
    steps_used: 0,
    sub_calls_used: 0,
    depth,
    prompt_read_chars_used: 0,
  }
}

///|
pub fn default_rlm_options(
  budget~ : RLMBudgetState = default_rlm_budget(),
  meta_preview_chars~ : Int32 = 200,
  task~ : String? = None,
  require_prompt_read_before_finalize~ : Bool = false,
  sub_runner~ : ((String) -> Result[String, String])? = None,
  symbol_runner~ : ((RLMExternalSymbolCall) -> Result[Json, String])? = None,
) -> RLMRunOptions {
  {
    budget,
    meta_preview_chars,
    task,
    require_prompt_read_before_finalize,
    sub_runner,
    symbol_runner,
  }
}
