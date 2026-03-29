local log = Log.open_topic("suspend-hook")

SimpleEventHook {
  name = "huawei-sound-fix/suspend-hook",
  interests = {
    EventInterest {
      Constraint { "event.type", "=", "node-state-changed" },
    },
  },
  execute = function(event)
    local node = event:get_subject()
    local props = event:get_properties()
    local new_state = props["event.subject.new-state"]
    local old_state = props["event.subject.old-state"]
    local node_name = node.properties["node.name"] or "unknown"

    if node_name:find("alsa_output", 1, true) and new_state == "running" then
      log:notice(string.format("node-state-changed name=%s old=%s new=%s", node_name, tostring(old_state), tostring(new_state)))
    end

  end,
}:register()

log:notice("loaded")
