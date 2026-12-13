extends RefCounted
class_name ContentId
## Shared validation for stable, save-safe content identifiers.

static func is_valid(value: String) -> bool:
	if value.is_empty() or value.length() > 96:
		return false
	for index in range(value.length()):
		var code := value.unicode_at(index)
		var allowed := (code >= 48 and code <= 57) or (code >= 65 and code <= 90) or (code >= 97 and code <= 122) or code in [45, 46, 58, 95]
		if not allowed:
			return false
	return true
