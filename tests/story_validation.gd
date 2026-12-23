extends SceneTree

const MainScript = preload("res://scripts/main.gd")

func _initialize() -> void:
	var story: Dictionary = MainScript.STORY
	var allowed_state := ["composure", "openness", "weariness", "mother", "mara"]
	var scene_count := story.size()
	var choice_count := 0

	assert(scene_count >= 15, "Expected the opening and second-day scenes to exist.")

	for scene_id in story:
		var scene: Dictionary = story[scene_id]
		assert(scene.has("date"), "Scene %s has no date." % scene_id)
		assert(scene.has("title") and not str(scene["title"]).is_empty(), "Scene %s has no title." % scene_id)
		assert(scene.has("body") and not str(scene["body"]).is_empty(), "Scene %s has no body." % scene_id)
		assert(scene.has("choices"), "Scene %s has no choices array." % scene_id)

		for choice in scene["choices"]:
			choice_count += 1
			assert(story.has(str(choice.get("next", ""))), "Scene %s points to a missing destination." % scene_id)
			assert(not str(choice.get("text", "")).is_empty(), "Scene %s has an empty choice." % scene_id)
			for state_key in choice.get("delta", {}):
				assert(allowed_state.has(str(state_key)), "Choice in %s changes unknown state: %s" % [scene_id, state_key])

	assert(story.has("morning") and story.has("day2_morning"), "The two-day story path is incomplete.")
	assert(story["end"]["choices"].size() > 0, "The first day must continue into the second day.")
	assert(story["chapter_two_end"]["choices"].is_empty(), "The current preview should have a clear ending.")

	print("Story validation passed: %d scenes, %d choices." % [scene_count, choice_count])
	quit(0)
