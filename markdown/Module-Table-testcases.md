---
title: "Module:Table/testcases"
wiki_url: "https://wiki.warframe.com/w/Module/Table/testcases"
wiki_timestamp: "2027-01-01T05:42:04Z"
---

|  |  |
| --- | --- |
| Test suite status | Failed |
| Scribunto test cases | 28/82 |
| Code coverage | 18/18 |

**Unit test report for [Table](/w/Module:Table "Module:Table").**

* `Execution time: 1.8 ms`
* `Test cases failing:`
  + `contains`
  + `copyKeyValues`
  + `deepCopy`
  + `filter`
  + `indexCount`
  + `insert`
  + `invertIndex`
  + `loadData`
  + `pack`
  + `shallowCopy`
  + `size`
  + `skpairs`
  + `sort`
  + `tableSort`
  + `unpack`
* `Test members missing:` `none`

## Scribunto test cases

| `table.concat`6/6 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Passing | ```lua table.concat({ "Apple", "Banana", "Cherry" }) ``` | AppleBananaCherry | AppleBananaCherry |  |
| Passing | ```lua table.concat({ "Apple", "Banana", "Cherry" }, ", ") ``` | Apple, Banana, Cherry | Apple, Banana, Cherry |  |
| Passing | ```lua table.concat({ "Apple", "Banana", "Cherry" }, "-", 2, 3) ``` | Banana-Cherry | Banana-Cherry |  |
| Passing | ```lua table.concat({ "Apple", "Banana", "Cherry" }, "-", 1, 2) ``` | Apple-Banana | Apple-Banana |  |
| Passing | ```lua table.concat({ 1, 2, 3 }, ",") ``` | 1,2,3 | 1,2,3 |  |
| Passing | ```lua table.concat({}) ``` |  |  |  |

| `table.contains`5/7 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.contains({ "Apple", "Banana", "Cherry" }, "Banana") ``` | true | { true, 2, "Banana", n = 3} | type `boolean` vs. `table` |
| Passing | ```lua table.contains({ "Apple", "Banana", "Cherry" }, "Grape") ``` | false | false |  |
| Failing | ```lua table.contains({ "Apple", "Banana" }, "apple", true) ``` | true | { true, 1, "Apple", n = 3} | type `boolean` vs. `table` |
| Passing | ```lua table.contains({ "Apple", "Banana" }, "apple") ``` | false | false |  |
| Passing | ```lua table.contains({}, "Apple") ``` | false | false |  |
| Passing | ```lua table.contains({ "Apple", "Banana" }) ``` | false | false |  |
| Passing | ```lua table.contains("invalid", "Apple") ``` | Error  table.contains(t, item, ignoreCase): t must be a table | Error  table.contains(t, item, ignoreCase): t must be a table |  |

| `table.copyKeyValues`2/6 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.copyKeyValues({  Fruit = {   Color = "Red",   Name = "Apple"  } }, {  Fruit = {   Color = "Red",   Name = "Apple"  } }, { "Name", "Color" }) ``` | { Fruit = { Color = "Red", Name = "Apple" }} | { Fruit = { Color = "Red", Name = "Apple" }} |  |
| Failing | ```lua table.copyKeyValues({  Fruit = {   Color = "Yellow",   Name = "Banana"  } }, {  Fruit = {   Color = "Yellow",   Name = "Apple"  } }, { "Name", "Color" }) ``` | { Fruit = { Color = "Yellow", Name = "Banana" }} | { Fruit = { Color = "Yellow", Name = "Banana" }} |  |
| Failing | ```lua table.copyKeyValues({  Fruit = {   Data = {    Value = 10   }  } }, {  Fruit = {   Data = {    Value = 10   }  } }, { "Data" }) ``` | { Fruit = { Data = { Value = 10 } }} | { Fruit = { Data = { Value = 10 } }} |  |
| Failing | ```lua table.copyKeyValues({  Fruit = {   Name = "Apple"  } }, {  Fruit = {   Name = "Banana"  } }, { "Name" }) ``` | { Fruit = { Name = "Apple" }} | { Fruit = { Name = "Apple" }} |  |
| Passing | ```lua table.copyKeyValues({}, {}, "Name") ``` | Error  table.copyKeyValues(targetTable, refTable, keyTable): all arguments must be table types | Error  table.copyKeyValues(targetTable, refTable, keyTable): all arguments must be table types |  |
| Passing | ```lua table.copyKeyValues("invalid", {}, {}) ``` | Error  table.copyKeyValues(targetTable, refTable, keyTable): all arguments must be table types | Error  table.copyKeyValues(targetTable, refTable, keyTable): all arguments must be table types |  |

| `table.deepCopy`0/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.deepCopy({  Count = 10,  Fruit = "Apple" }) ``` | { Count = 10, Fruit = "Apple"} | { Count = 10, Fruit = "Apple"} |  |
| Failing | ```lua table.deepCopy({  Fruit = {   Details = {    Color = "Red"   },   Name = "Apple"  } }) ``` | { Fruit = { Details = { Color = "Red" }, Name = "Apple" }} | { Fruit = { Details = { Color = "Red" }, Name = "Apple" }} |  |
| Failing | ```lua table.deepCopy({}) ``` | {} | {} |  |
| Failing | ```lua table.deepCopy({ "Apple",  [3] = "Cherry",  Name = "Fruit" }) ``` | { "Apple", [3] = "Cherry", Name = "Fruit"} | { "Apple", [3] = "Cherry", Name = "Fruit"} |  |

| `table.filter`2/6 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.filter({  Apple = 1,  Apricot = 3,  Banana = 2 }, "Ap") ``` | { Apple = 1, Apricot = 3} | Error  bad argument #2 to 'find' (string expected, got function) | error |
| Failing | ```lua table.filter({  Apple = 1,  Banana = 2,  Cherry = 3 }, ) ``` | { Banana = 2, Cherry = 3} | { Banana = 2, Cherry = 3} |  |
| Failing | ```lua table.filter({  Apple = 1,  Banana = 2,  Cherry = 3 }, ) ``` | { Banana = 2} | { Banana = 2} |  |
| Failing | ```lua table.filter({}, "Apple") ``` | {} | {} |  |
| Passing | ```lua table.filter({  Apple = 1 }, 123) ``` | nil | nil |  |
| Passing | ```lua table.filter("invalid", "Apple") ``` | Error  table.filter(t, search): t must be a table | Error  table.filter(t, search): t must be a table |  |

| `table.indexCount`0/6 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.indexCount({}) ``` | { 0, n = 2} | { 0, n = 2} |  |
| Failing | ```lua table.indexCount({ "Apple", "Banana", "Cherry" }) ``` | { 3, 3, n = 2} | { 3, 3, n = 2} |  |
| Failing | ```lua table.indexCount({ "Apple", "Banana",  Name = "Fruit" }) ``` | { 2, 2, n = 2} | { 2, 2, n = 2} |  |
| Failing | ```lua table.indexCount({ "Apple", "Banana",  [4] = "Cherry" }) ``` | { 2, 2, n = 2} | { 2, 2, n = 2} |  |
| Failing | ```lua table.indexCount({ "Apple",  [3] = "Cherry" }) ``` | { 1, 1, n = 2} | { 1, 1, n = 2} |  |
| Failing | ```lua table.indexCount("invalid") ``` | Error { "table.indexCount(t): t must be a table", { err = true }, n = 2} | Error  table.indexCount(t): t must be a table | type `table` vs. `string` |

| `table.insert`0/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.insert({ "Apple", "Cherry", "Banana" }, "Banana") ``` | { "Apple", "Cherry", "Banana" } | nil | type `table` vs. `nil` |
| Failing | ```lua table.insert({ "Apple", "Banana", "Cherry" }, 2, "Banana") ``` | { "Apple", "Banana", "Cherry" } | nil | type `table` vs. `nil` |
| Failing | ```lua table.insert({ "Apple" }, "Apple") ``` | { "Apple" } | nil | type `table` vs. `nil` |
| Failing | ```lua table.insert({ "Apple", "Banana" }, 2, "Banana") ``` | { "Apple", "Banana" } | nil | type `table` vs. `nil` |

| `table.invertIndex`1/5 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.invertIndex({  first = {   Name = "Apple"  },  second = {   Name = "Banana"  } }, "Name") ``` | { Apple = { { Name = "Apple" } }, Banana = { { Name = "Banana" } }} | { Apple = { { Name = "Apple" } }, Banana = { { Name = "Banana" } }} |  |
| Failing | ```lua table.invertIndex({  first = {   Name = "Apple"  },  second = {   Name = "Apple"  } }, "Name") ``` | { Apple = { { Name = "Apple" }, { Name = "Apple" } }} | { Apple = { { Name = "Apple" }, { Name = "Apple" } }} |  |
| Failing | ```lua table.invertIndex({  first = {   Name = "Apple"  },  second = {   Color = "Yellow"  } }, "Name") ``` | { Apple = { { Name = "Apple" } }} | { Apple = { { Name = "Apple" } }} |  |
| Failing | ```lua table.invertIndex({}, "Name") ``` | {} | {} |  |
| Passing | ```lua table.invertIndex("invalid", "Name") ``` | Error  table.invertIndex(t, keyName): t must be a table | Error  table.invertIndex(t, keyName): t must be a table |  |

| `table.loadData`0/1 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.loadData("Module:Table/testcases/data") ``` | { Fruit = "Apple"} | { Fruit = "Apple"} |  |

| `table.pack`0/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.pack("Apple", "Banana", "Cherry") ``` | { "Apple", "Banana", "Cherry", n = 3} | { "Apple", "Banana", "Cherry", n = 3} |  |
| Failing | ```lua table.pack("Apple", [3] = "Cherry") ``` | { "Apple", [3] = "Cherry", n = 3} | { "Apple", [3] = "Cherry", n = 3} |  |
| Failing | ```lua table.pack() ``` | { n = 0} | { n = 0} |  |
| Failing | ```lua table.pack() ``` | { n = 1} | { n = 0} |  |

| `table.remove`4/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Passing | ```lua table.remove({ "Apple", "Banana" }) ``` | Cherry | Cherry |  |
| Passing | ```lua table.remove({ "Apple", "Cherry" }, 2) ``` | Banana | Banana |  |
| Passing | ```lua table.remove({}, 1) ``` | Apple | Apple |  |
| Passing | ```lua table.remove({}) ``` | nil | nil |  |

| `table.shallowCopy`0/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.shallowCopy({  Count = 10,  Fruit = "Apple" }) ``` | { Count = 10, Fruit = "Apple"} | { Count = 10, Fruit = "Apple"} |  |
| Failing | ```lua table.shallowCopy({  Fruit = {   Name = "Apple"  } }) ``` | { Fruit = { Name = "Apple" }} | { Fruit = { Name = "Apple" }} |  |
| Failing | ```lua table.shallowCopy({}) ``` | {} | {} |  |
| Failing | ```lua table.shallowCopy({ "Apple",  Name = "Fruit" }) ``` | { "Apple", Name = "Fruit"} | { "Apple", Name = "Fruit"} |  |

| `table.size`6/8 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Passing | ```lua table.size({ "A", "B", "C", "D", "E" }) ``` | 5 | 5 |  |
| Passing | ```lua table.size({  Apple = "A",  Banana = "B",  Cherry = "C" }) ``` | 3 | 3 |  |
| Failing | ```lua table.size({ "B",  Apple = "A",  Cherry = "C" }, "D") ``` | 4 | 3 |  |
| Failing | ```lua table.size({ "A",  Bannana = "B",  Cherry = "C" }, "D") ``` | 4 | 3 |  |
| Passing | ```lua table.size({}) ``` | 0 | 0 |  |
| Passing | ```lua table.size({}) ``` | 0 | 0 |  |
| Passing | ```lua table.size({ "A", "B",  [4] = "C" }) ``` | 3 | 3 |  |
| Passing | ```lua table.size({ "A", "B", "C" }) ``` | 3 | 3 |  |

| `table.skpairs`0/5 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.skpairs({  Bat = 4,  Cat = 5,  Hat = 7 }) ``` | { { "Bat", 4, "Cat", 5, "Hat", 7 }, n = 3} | { <function 1>, { i = { Bat = 1, Cat = 2, Hat = 3 }, k = { "Bat", "Cat", "Hat" }, t = { Bat = 4, Cat = 5, Hat = 7 } }, n = 3} |  |
| Failing | ```lua table.skpairs({  Bat = 4,  Cat = 5,  Hat = 7 }, true) ``` | { { "Hat", 7, "Cat", 5, "Bat", 4 }, n = 3} | { <function 1>, { i = { Bat = 3, Cat = 2, Hat = 1 }, k = { "Hat", "Cat", "Bat" }, t = { Bat = 4, Cat = 5, Hat = 7 } }, n = 3} |  |
| Failing | ```lua table.skpairs({  Bat = 4,  Cat = 5,  Hat = 7 }, ) ``` | { { "Hat", 7, "Cat", 5, "Bat", 4 }, n = 3} | { <function 1>, { i = { Bat = 3, Cat = 2, Hat = 1 }, k = { "Hat", "Cat", "Bat" }, t = { Bat = 4, Cat = 5, Hat = 7 } }, n = 3} |  |
| Failing | ```lua table.skpairs({}) ``` | { {}, n = 3} | { <function 1>, { i = {}, k = {}, t = {} }, n = 3} |  |
| Failing | ```lua table.skpairs("invalid") ``` | Error { "table.skpairs(t[, sortTable]): t must be a table", { err = true }, n = 3} | Error  table.skpairs(t[, sortTable]): t must be a table | type `table` vs. `string` |

| `table.sort`0/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.sort({ 1, 2, 3 }) ``` | { 1, 2, 3 } | { 1, 2, 3 } |  |
| Failing | ```lua table.sort({ "Apple", "Banana", "Cherry" }) ``` | { "Apple", "Banana", "Cherry" } | { "Apple", "Banana", "Cherry" } |  |
| Failing | ```lua table.sort({ 3, 2, 1 }, ) ``` | { 3, 2, 1 } | { 3, 2, 1 } |  |
| Failing | ```lua table.sort({}) ``` | {} | {} |  |

| `table.tableSort`1/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.tableSort({ {   Count = 1,   Name = "Apple"  }, {   Count = 2,   Name = "Cherry"  }, {   Count = 3,   Name = "Banana"  } }, "Count", true) ``` | { { Count = 1, Name = "Apple" }, { Count = 2, Name = "Cherry" }, { Count = 3, Name = "Banana" } } | { { Count = 1, Name = "Apple" }, { Count = 2, Name = "Cherry" }, { Count = 3, Name = "Banana" } } |  |
| Failing | ```lua table.tableSort({ {   Count = 3,   Name = "Banana"  }, {   Count = 2,   Name = "Cherry"  }, {   Count = 1,   Name = "Apple"  } }, "Count") ``` | { { Count = 3, Name = "Banana" }, { Count = 2, Name = "Cherry" }, { Count = 1, Name = "Apple" } } | { { Count = 3, Name = "Banana" }, { Count = 2, Name = "Cherry" }, { Count = 1, Name = "Apple" } } |  |
| Failing | ```lua table.tableSort({ {   Name = "Apple"  }, {   Name = "Banana"  }, {   Name = "Cherry"  } }, "Name", true) ``` | { { Name = "Apple" }, { Name = "Banana" }, { Name = "Cherry" } } | { { Name = "Apple" }, { Name = "Banana" }, { Name = "Cherry" } } |  |
| Passing | ```lua table.tableSort("invalid", "Name", true) ``` | Error  table.tableSort(t, sortCol, sortAscend): t must be a table | Error  table.tableSort(t, sortCol, sortAscend): t must be a table |  |

| `table.unpack`1/4 | | | | |
| --- | --- | --- | --- | --- |
| Status | Code | Expected | Actual | Differs at |
| Failing | ```lua table.unpack({ "Apple", "Banana", "Cherry" }) ``` | Apple | { "Apple", "Banana", "Cherry", n = 3} | type `string` vs. `table` |
| Failing | ```lua table.unpack({ "Apple", "Banana", "Cherry" }, 2) ``` | Banana | { "Banana", "Cherry", n = 2} | type `string` vs. `table` |
| Failing | ```lua table.unpack({ "Apple", "Banana", "Cherry" }, 1, 2) ``` | Apple | { "Apple", "Banana", n = 2} | type `string` vs. `table` |
| Passing | ```lua table.unpack({}) ``` | nil | nil |  |

---

```lua
-- local userError = require('Dev:User error');
-- local notEnoughArgs = '$1: not enough arguments';

-- { 'Apple', 'Apricot', 'Avocado', 'Abiu', 'Acai', 'Acerola', 'Ackee', 'Arhat', 'American Mayapple', 'African Cherry Orange', 'Amazon grape', 'Araza', 'Alligator apple', 'Ambarella', 'African Cucumber', 'African Medlar', 'African Moringa', 'Agave Plant', 'Aizen Fruit', 'American Black Elderberry', 'American Chestnut', 'American Hazelnut Shrub', 'American Red Raspberry', 'Aprium', 'Atemoya', 'Atherton Raspberry', 'Banana', 'Berry', 'Bayberry', 'Blueberry', 'Blackberry', 'Boysenberry', 'Bearberry', 'Bilberry', 'Barberry', 'Buffaloberry', 'Black cherry', 'Beach plum', 'Black raspberry', 'Black apple', 'Blue tongue', 'Bolwarra', 'Burdekin plum', 'Bramble', 'Broadleaf Bramble', 'Black mulberry', 'Blood orange', 'Babaco', 'Bael', 'Barbadine', 'Barbados cherry', 'Betel nut', 'Bilimbi', 'Bitter gourd', 'Black sapote', 'Bottle gourd', 'Brazil nut', 'Breadfruit', 'Burmese grape', 'Blackcurrant', 'Bignay', 'Beechnut', 'Bacuri Fruit', 'Balsam Apple', 'Batuan Fruit', 'Blood Lime', 'Brazilian Guava', 'Brush cherry', 'Cantaloupe', 'Chokeberry', 'Cranberry', 'Cloudberry', 'Crowberry', 'Conkerberry', 'Calabash', 'Calamansi', 'Calamondins', 'Canistel', 'Cape Gooseberry', 'Capuli Cherry', 'Carob Fruit', 'Cashew Apple', 'Cedar Bay Cherry', 'Cempedak', 'Ceylon Gooseberry', 'Charichuelo Fruit', 'Chayote Fruit', 'Cherimoya Fruit', 'cherry Fruit', 'Chokecherry', 'Citrofortunella', 'Clementines', 'Cluster Fig', 'Coco Plum', 'Common Apple Berry', 'Cornelian Cherry', 'Cucumber', 'Cupuacu', 'Damson', 'Date plum', 'Davidson's plum', 'Dead Man's Fingers', 'Dekopon', 'Desert fig', 'Desert lime', 'Dodder laurel', 'Double Coconut', 'Dragon Fruit', 'Duku fruit', 'Durian', 'Eastern Hawthorn', 'Elephant apple', 'Emu Apple', 'Emu berry', 'Fairchild tangerine', 'False mastic', 'Feijoa', 'Fibrous Satinash', 'Finger Lime', 'Florida strangler fig', 'Forest strawberries', 'Gac Fruit', 'Galia melon', 'Gambooge', 'Genip', 'Giant Granadilla', 'Golden apple', 'Goumi Fruit', 'Governor’s Plum', 'Granadilla', 'Grapefruit', 'Grapes', 'Grapple', 'Greengage', 'Ground Plum', 'Grumichama', 'Guanabana', 'Guarana', 'Guavaberry', 'Hackberry', 'Hardy-kiwi', 'Hawthorn', 'Honeydew', 'Honeysuckle', 'Horned melon', 'Huckleberry', 'Huito', 'Ice Cream Bean', 'Ilama', 'Illawarra Plum', 'Imbe fruit', 'Indian almond', 'Indian Fig', 'Indian Gooseberry', 'Indian jujube', 'Indian Prune', 'Jabotacaba', 'Jackfruit', 'Jambul fruit', 'Japanese Persimmon', 'Jatoba fruit', 'Jelly Palm', 'Jocote', 'Jostaberry', 'Jujube', 'Junglesop', 'Juniper berry', 'Kabosu Fruit', 'Kaffir lime', 'Kahikatea', 'Kakadu plum', 'Kapok', 'Karkalla', 'Karonda', 'Kei apple', 'Kepel', 'Keule', 'Kiwi', 'Korlan', 'Kumquat', 'Kundong', 'Kutjera', 'Kwai Muk', 'Lablab', 'Lady apple', 'Lakoocha', 'Langsat', 'Lapsi', 'Lardizabala', 'Lemato', 'Lemon aspen', 'Lemons', 'Leucaena', 'Lillypilly', 'Limeberry', 'Limequat', 'Lingonberry', 'Loganberry', 'Loquat', 'Lucuma', 'Lychee', 'Macadamia', 'Madrono', 'Malay Apple', 'Mamey Sapote', 'Mammee Apple', 'Mamoncillo', 'Mandarin', 'Mangaba', 'Mangosteen', 'Manila Tamarind', 'Manoao', 'Ma-praang', 'Maqui', 'Marang', 'Marionberry', 'Marula', 'Mayan Nut', 'Mayapple', 'Maypop', 'Melinjo', 'MelonPear', 'Midyim', 'Miracle fruit', 'Mock Strawberry', 'Monstera Delicisiosa', 'Mora de Castilla', 'Morinda', 'Mountain pepper', 'Mountain Soursop', 'Muscadine', 'Naartjie', 'Nageia', 'Nance', 'Naranjilla', 'Nectacotum', 'Nectarines', 'Neem', 'Nere', 'Nonda plum', 'Nungu', 'Nutmeg', 'Oil Palm', 'Olallieberry', 'Olive', 'Orangelo', 'Oranges', 'Oregon grape', 'Oroblanco', 'Ortanique', 'Otaheite gooseberry', 'Papaya', 'Passion Fruit', 'Peach', 'Peach palm', 'Peanut', 'Pears', 'Pecan', 'Pequi', 'Persian lime', 'Persimmon', 'Peumo', 'Phalsa', 'Physalis Fruit', 'Pigeon pea', 'Pigeon plum', 'Pigface', 'Pili Nut', 'Pine apple', 'Pineberry', 'Pink-flowered Native Raspberry', 'Plum', 'Plumcot', 'Pluot', 'Pomato', 'Pomegranate', 'Pulasan', 'Pummelo', 'Rambutan', 'Rangpur', 'Red Mombin', 'Riberry', 'Rollinia', 'Rose Apple', 'Safou', 'Salak', 'Santol', 'Sapodilla', 'Soncoya', 'Star Apple', 'Star Fruit', 'Strawberry guava', 'Sugar Apple', 'Sweet Orange', 'Sweet Pepper', 'Tamarind', 'Tangelo', 'Tangor', 'Tayberry', 'Tomato', 'Ugli', 'Vanilla', 'Velvet apple', 'Walnut', 'Watermelon', 'Wax jambu', 'White sapote', 'Youngberry', 'Yuzu' }

return {
    concat = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Concatenates all elements using the default separator.
            { { { 'Apple', 'Banana', 'Cherry' } }, 'AppleBananaCherry' },

            -- Concatenates elements using a custom separator.
            { { { 'Apple', 'Banana', 'Cherry' }, ', ' }, 'Apple, Banana, Cherry' },

            -- Concatenates elements within the specified index range.
            { { { 'Apple', 'Banana', 'Cherry' }, '-', 2, 3 }, 'Banana-Cherry' },

            -- Concatenates elements within a different index range.
            { { { 'Apple', 'Banana', 'Cherry' }, '-', 1, 2 }, 'Apple-Banana' },

            -- Concatenates an array containing numeric values.
            { { { 1, 2, 3 }, ',' }, '1,2,3' },

            -- Returns an empty string when given an empty table.
            { { {} }, '' },
        },
    },

    contains = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Finds an existing element and returns its index and value.
            { { { 'Apple', 'Banana', 'Cherry' }, 'Banana' }, true, 2, 'Banana' },

            -- Returns false when the requested element does not exist.
            { { { 'Apple', 'Banana', 'Cherry' }, 'Grape' }, false },

            -- Finds an element using case-insensitive matching.
            { { { 'Apple', 'Banana' }, 'apple', true }, true, 1, 'Apple' },

            -- Does not match elements with different casing when case-sensitive.
            { { { 'Apple', 'Banana' }, 'apple', false }, false },

            -- Returns false when searching an empty table.
            { { {}, 'Apple' }, false },

            -- Returns false when the search item is nil.
            { { { 'Apple', 'Banana' }, nil }, false },

            -- Raises an error when the input is not a table.
            { { 'invalid', 'Apple' }, 'table.contains(t, item, ignoreCase): t must be a table', {err = true} },
        },
    },

    copyKeyValues = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Copies missing values from the reference table.
            {
                {
                    { Fruit = {} },
                    { Fruit = { Name = 'Apple', Color = 'Red' } },
                    { 'Name', 'Color' },
                },
                { Fruit = { Name = 'Apple', Color = 'Red' } },
            },

            -- Preserves existing values while copying missing values.
            {
                {
                    { Fruit = { Name = 'Banana' } },
                    { Fruit = { Name = 'Apple', Color = 'Yellow' } },
                    { 'Name', 'Color' },
                },
                { Fruit = { Name = 'Banana', Color = 'Yellow' } },
            },

            -- Deep copies nested table values from the reference table.
            {
                {
                    { Fruit = {} },
                    { Fruit = { Data = { Value = 10 } } },
                    { 'Data' },
                },
                { Fruit = { Data = { Value = 10 } } },
            },

            -- Does not overwrite an existing target value.
            {
                {
                    { Fruit = { Name = 'Apple' } },
                    { Fruit = { Name = 'Banana' } },
                    { 'Name' },
                },
                { Fruit = { Name = 'Apple' } },
            },

            -- Raises an error when the key list is not a table.
            {
                { {}, {}, 'Name' },
                'table.copyKeyValues(targetTable, refTable, keyTable): all arguments must be table types',
                { err = true },
            },

            -- Raises an error when the target table is not a table.
            {
                { 'invalid', {}, {} },
                'table.copyKeyValues(targetTable, refTable, keyTable): all arguments must be table types',
                { err = true },
            },
        },
    },

    deepCopy = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Copies a table containing simple key-value pairs.
            {
                { { Fruit = 'Apple', Count = 10 } },
                { Fruit = 'Apple', Count = 10 },
            },

            -- Copies nested tables and their contents.
            {
                { { Fruit = { Name = 'Apple', Details = { Color = 'Red' } } } },
                { Fruit = { Name = 'Apple', Details = { Color = 'Red' } } },
            },

            -- Returns an empty copy when given an empty table.
            {
                { {} },
                {},
            },

            -- Preserves indexed and named keys when copying a table.
            {
                { { [1] = 'Apple', [3] = 'Cherry', Name = 'Fruit' } },
                { [1] = 'Apple', [3] = 'Cherry', Name = 'Fruit' },
            },
        },
    },

    filter = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Filters table entries using a string pattern matching their keys.
            {
                { { Apple = 1, Banana = 2, Apricot = 3 }, 'Ap' },
                { Apple = 1, Apricot = 3 },
            },

            -- Filters table entries using a predicate that checks their values.
            {
                {
                    { Apple = 1, Banana = 2, Cherry = 3 },
                    function(k, v) return v > 1 end,
                },
                { Banana = 2, Cherry = 3 },
            },

            -- Filters table entries using a predicate that checks their keys.
            {
                {
                    { Apple = 1, Banana = 2, Cherry = 3 },
                    function(k) return k == 'Banana' end,
                },
                { Banana = 2 },
            },

            -- Returns an empty table when filtering an empty table.
            {
                { {}, 'Apple' },
                {},
            },

            -- Returns nil when the search argument has an unsupported type.
            {
                { { Apple = 1 }, 123 },
                nil,
            },

            -- Raises an error when the input is not a table.
            {
                { 'invalid', 'Apple' },
                'table.filter(t, search): t must be a table',
                { err = true },
            },
        },
    },

    indexCount = {
        options = { mode = 'method', numReturns = 2, unpk = true },
        tests = {
            -- Returns zero indexed elements and nil as the maximum index for an empty table.
            { { {} }, 0, nil },

            -- Counts all elements in a contiguous array.
            { { { 'Apple', 'Banana', 'Cherry' } }, 3, 3 },

            -- Counts indexed elements while ignoring named keys.
            { { { 'Apple', 'Banana', Name = 'Fruit' } }, 2, 2 },

            -- Stops counting when an indexed element is missing.
            { { { [1] = 'Apple', [2] = 'Banana', [4] = 'Cherry' } }, 2, 2 },

            -- Counts only the contiguous indexed elements before a missing index.
            { { { [1] = 'Apple', [3] = 'Cherry' } }, 1, 1 },

            -- Raises an error when the input is not a table.
            { { 'invalid' }, 'table.indexCount(t): t must be a table', { err = true } },
        },
    },

    insert = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Appends an element to the end of an array.
            { { { 'Apple', 'Cherry' }, 'Banana' }, { 'Apple', 'Cherry', 'Banana' } },

            -- Inserts an element at the specified position.
            { { { 'Apple', 'Cherry' }, 2, 'Banana' }, { 'Apple', 'Banana', 'Cherry' } },

            -- Inserts an element into an empty table.
            { { {}, 'Apple' }, { 'Apple' } },

            -- Inserts an element at the end using an explicit position.
            { { { 'Apple' }, 2, 'Banana' }, { 'Apple', 'Banana' } },
        },
    },

    invertIndex = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Creates an inverted index using the specified field.
            {
                {
                    {
                        first = { Name = 'Apple' },
                        second = { Name = 'Banana' },
                    },
                    'Name',
                },
                {
                    Apple = {
                        { Name = 'Apple' },
                    },
                    Banana = {
                        { Name = 'Banana' },
                    },
                },
            },

            -- Groups entries that share the same indexed value.
            {
                {
                    {
                        first = { Name = 'Apple' },
                        second = { Name = 'Apple' },
                    },
                    'Name',
                },
                {
                    Apple = {
                        { Name = 'Apple' },
                        { Name = 'Apple' },
                    },
                },
            },

            -- Ignores entries that do not contain the specified field.
            {
                {
                    {
                        first = { Name = 'Apple' },
                        second = { Color = 'Yellow' },
                    },
                    'Name',
                },
                {
                    Apple = {
                        { Name = 'Apple' },
                    },
                },
            },

            -- Returns an empty table when given an empty input table.
            {
                { {}, 'Name' },
                {},
            },

            -- Raises an error when the input is not a table.
            {
                { 'invalid', 'Name' },
                'table.invertIndex(t, keyName): t must be a table',
                { err = true },
            },
        },
    },
	
	loadData = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Loads a copy of a registered data module.
            {
                { 'Module:Table/testcases/data' },
                { Fruit = 'Apple' },
            },
        },
    },

    pack = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Packs multiple arguments and records their total count.
            {
                { 'Apple', 'Banana', 'Cherry' },
                { n = 3, 'Apple', 'Banana', 'Cherry' },
            },

            -- Preserves nil values and the original argument count.
            {
                { 'Apple', nil, 'Cherry' },
                { n = 3, 'Apple', nil, 'Cherry' },
            },

            -- Returns a table with zero arguments when called without arguments.
            {
                {},
                { n = 0 },
            },

            -- Preserves the argument count when the only argument is nil.
            {
                { nil },
                { n = 1 },
            },
        },
    },

    remove = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Removes and returns the last element by default.
            { { { 'Apple', 'Banana', 'Cherry' } }, 'Cherry' },

            -- Removes and returns the element at the specified position.
            { { { 'Apple', 'Banana', 'Cherry' }, 2 }, 'Banana' },

            -- Removes the only element from an array.
            { { { 'Apple' }, 1 }, 'Apple' },

            -- Returns nil when removing an element from an empty table.
            { { {} }, nil },
        },
    },

    shallowCopy = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Copies a table containing simple key-value pairs.
            {
                { { Fruit = 'Apple', Count = 10 } },
                { Fruit = 'Apple', Count = 10 },
            },

            -- Copies nested table values.
            {
                { { Fruit = { Name = 'Apple' } } },
                { Fruit = { Name = 'Apple' } },
            },

            -- Returns an empty copy when given an empty table.
            {
                { {} },
                {},
            },

            -- Preserves indexed and named keys when copying a table.
            {
                { { [1] = 'Apple', Name = 'Fruit' } },
                { [1] = 'Apple', Name = 'Fruit' },
            },
        },
    },

	size = {
		options = { mode = 'method', unpk = true },
		tests = {
			-- Array-like
			{
				{ { 'A', 'B', 'C', 'D', 'E' } },
				5
			},

			-- Associative table-like
			{
				{ { ['Apple'] = 'A', ['Banana'] = 'B', ['Cherry'] = 'C' } },
				3
			},

			-- Array and associative table mix, associative key first
			{
				{ { ['Apple'] = 'A', 'B', ['Cherry'] = 'C' }, 'D' },
				4
			},

			-- Array and associative table mix, flat value first
			{
				{ { 'A', ['Bannana'] = 'B', ['Cherry'] = 'C' }, 'D' },
				4
			},
			
			-- Empty table
			{
				{ {} },
				0
			},
			
			-- Ignores nil
			{
				{ { nil } },
				0
			},

			{
				{ { 'A', 'B', nil, 'C' } },
				3
			},

			{
				{ { 'A', 'B', 'C', nil } },
				3
			}
		}
	},
	
    skpairs = {
        options = { mode = 'method', numReturns = 3, unpk = true },
        tests = {
            -- Iterates through table keys in ascending alphabetical order.
            {
                { { Cat = 5, Bat = 4, Hat = 7 } },
                {
                    'Bat', 4,
                    'Cat', 5,
                    'Hat', 7,
                },
            },

            -- Iterates through table keys in descending alphabetical order.
            {
                { { Cat = 5, Bat = 4, Hat = 7 }, true },
                {
                    'Hat', 7,
                    'Cat', 5,
                    'Bat', 4,
                },
            },

            -- Iterates through table keys using a custom comparator.
            {
                {
                    { Cat = 5, Bat = 4, Hat = 7 },
                    function(a, b) return a > b end,
                },
                {
                    'Hat', 7,
                    'Cat', 5,
                    'Bat', 4,
                },
            },

            -- Returns an iterator that produces no entries for an empty table.
            {
                { {} },
                {},
            },

            -- Raises an error when the input is not a table.
            {
                { 'invalid' },
                'table.skpairs(t[, sortTable]): t must be a table',
                { err = true },
            },
        },
    },

    sort = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Sorts numeric elements in ascending order.
            { { { 3, 1, 2 } }, { 1, 2, 3 } },

            -- Sorts string elements in alphabetical order.
            { { { 'Cherry', 'Apple', 'Banana' } }, { 'Apple', 'Banana', 'Cherry' } },

            -- Sorts numeric elements in descending order using a custom comparator.
            {
                {
                    { 1, 3, 2 },
                    function(a, b) return a > b end,
                },
                { 3, 2, 1 },
            },

            -- Handles an empty table without changing its contents.
            { { {} }, {} },
        },
    },

    tableSort = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Sorts table entries by a numeric column in ascending order.
            {
                {
                    {
                        { Name = 'Banana', Count = 3 },
                        { Name = 'Apple', Count = 1 },
                        { Name = 'Cherry', Count = 2 },
                    },
                    'Count',
                    true,
                },
                {
                    { Name = 'Apple', Count = 1 },
                    { Name = 'Cherry', Count = 2 },
                    { Name = 'Banana', Count = 3 },
                },
            },

            -- Sorts table entries by a numeric column in descending order.
            {
                {
                    {
                        { Name = 'Banana', Count = 3 },
                        { Name = 'Apple', Count = 1 },
                        { Name = 'Cherry', Count = 2 },
                    },
                    'Count',
                    false,
                },
                {
                    { Name = 'Banana', Count = 3 },
                    { Name = 'Cherry', Count = 2 },
                    { Name = 'Apple', Count = 1 },
                },
            },

            -- Sorts table entries by a string column in ascending alphabetical order.
            {
                {
                    {
                        { Name = 'Cherry' },
                        { Name = 'Apple' },
                        { Name = 'Banana' },
                    },
                    'Name',
                    true,
                },
                {
                    { Name = 'Apple' },
                    { Name = 'Banana' },
                    { Name = 'Cherry' },
                },
            },

            -- Raises an error when the input is not a table.
            {
                { 'invalid', 'Name', true },
                'table.tableSort(t, sortCol, sortAscend): t must be a table',
                { err = true },
            },
        },
    },

    unpack = {
        options = { mode = 'method', unpk = true },
        tests = {
            -- Unpacks all elements in an array.
            { { { 'Apple', 'Banana', 'Cherry' } }, 'Apple', 'Banana', 'Cherry' },

            -- Unpacks elements starting from the specified index.
            { { { 'Apple', 'Banana', 'Cherry' }, 2 }, 'Banana', 'Cherry' },

            -- Unpacks elements within the specified index range.
            { { { 'Apple', 'Banana', 'Cherry' }, 1, 2 }, 'Apple', 'Banana' },

            -- Returns no values when unpacking an empty table.
            { { {} }, nil },
        },
    },
}
```

