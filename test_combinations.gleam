import gleam/int
import gleam/io
import gleam/result
import project2_fixed.{
  get_system_time_millis, parse_algorithm, parse_topology, run_gossip_simulation,
  run_pushsum_simulation,
}

pub fn main() {
  io.println("🚀 === COMPREHENSIVE TIMING ANALYSIS ===")
  io.println("")

  let test_cases = [
    #(100, "full", "gossip"),
    #(100, "line", "gossip"),
    #(100, "3D", "gossip"),
    #(100, "imp3D", "gossip"),
    #(100, "full", "push-sum"),
    #(100, "line", "push-sum"),
    #(100, "3D", "push-sum"),
    #(100, "imp3D", "push-sum"),
    #(200, "line", "push-sum"),
    #(300, "line", "push-sum"),
    #(500, "line", "gossip"),
    #(500, "full", "gossip"),
  ]

  test_cases
  |> list.index_map(fn(config, i) {
    let #(num_nodes, topology_str, algorithm_str) = config
    let topology = case parse_topology(topology_str) {
      Ok(t) -> t
      Error(_) -> project2_fixed.Full
    }
    let algorithm = case parse_algorithm(algorithm_str) {
      Ok(a) -> a
      Error(_) -> project2_fixed.Gossip
    }

    io.println(
      "🧪 Test "
      <> int.to_string(i + 1)
      <> ": "
      <> int.to_string(num_nodes)
      <> " nodes, "
      <> topology_str
      <> ", "
      <> algorithm_str,
    )

    let start_time = get_system_time_millis()

    case algorithm {
      project2_fixed.Gossip -> {
        let _convergence_time = run_gossip_simulation(num_nodes, topology)
        let end_time = get_system_time_millis()
        let actual_time = end_time - start_time
        io.println("   ⏱️  Time: " <> int.to_string(actual_time) <> " ms")
        io.println("")
      }
      project2_fixed.PushSum -> {
        let _convergence_time = run_pushsum_simulation(num_nodes, topology)
        let end_time = get_system_time_millis()
        let actual_time = end_time - start_time
        io.println("   ⏱️  Time: " <> int.to_string(actual_time) <> " ms")
        io.println("")
      }
    }
  })

  io.println("✅ All tests completed!")
}
