public import GS1_General_Specifications_Standard

extension GS1.GeneralSpecificationsStandard {
    public enum Laws {}
}

extension GS1.GeneralSpecificationsStandard.Laws {

    public static func reading<Key: GS1.GeneralSpecificationsStandard.Key>(_ text: String, keepsItAs _: Key.Type) -> Bool {
        do throws(GS1.GeneralSpecificationsStandard.Error) {
            let key = try Key(text)
            let again = try Key(key.value)
            return key.value.utf8.elementsEqual(text.utf8) && key.description.utf8.elementsEqual(text.utf8) && again == key
        } catch {
            return false
        }
    }

    public static func equality<Key: GS1.GeneralSpecificationsStandard.Key>(of one: Key, and other: Key) -> Bool {
        let isSame = one.value.utf8.elementsEqual(other.value.utf8)
        return (one == other) == isSame && (!isSame || one.hashValue == other.hashValue)
    }

    public static func refusal<Key: GS1.GeneralSpecificationsStandard.Key>(ofSpaceAround key: Key) -> Bool {
        [" " + key.value, key.value + " ", key.value + "\n"].allSatisfy { text in
            do throws(GS1.GeneralSpecificationsStandard.Error) {
                _ = try Key(text)
                return false
            } catch {
                return true
            }
        }
    }
}
