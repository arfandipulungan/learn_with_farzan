$base = 'C:\LEARN-VIBECODING\MobileApps-English\content-hosting\source'

function CreatePack($id, $title, $level, $units, $vocab, $lessons) {
    $packDir = Join-Path $base $id
    $levelDir = Join-Path (Join-Path $packDir 'content') $level
    
    $unitsDir = Join-Path $levelDir 'units'
    $vocabDir = Join-Path $levelDir 'vocab'
    $lessonsDir = Join-Path $levelDir 'lessons'
    $phrasesDir = Join-Path $levelDir 'phrases'
    $grammarDir = Join-Path $levelDir 'grammar'
    
    if (Test-Path $packDir) { Remove-Item $packDir -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $unitsDir | Out-Null
    New-Item -ItemType Directory -Force -Path $vocabDir | Out-Null
    New-Item -ItemType Directory -Force -Path $lessonsDir | Out-Null
    New-Item -ItemType Directory -Force -Path $phrasesDir | Out-Null
    New-Item -ItemType Directory -Force -Path $grammarDir | Out-Null
    
    # pack.json
    @{
        id = $id
        title = $title
        version = 1
        level = $level
        minAppVersion = '1.0.0'
    } | ConvertTo-Json | Set-Content -Path (Join-Path $packDir 'pack.json')
    
    # manifest.json at root
    @{
        id = $id
        title = $title
        version = 1
        level = $level
        minAppVersion = '1.0.0'
    } | ConvertTo-Json | Set-Content -Path (Join-Path $packDir 'manifest.json')
    
    # Units manifest
    $unitIds = $units | ForEach-Object { $_.id }
    $unitIds | ConvertTo-Json | Set-Content -Path (Join-Path $unitsDir 'manifest.json')
    
    foreach ($unit in $units) {
        @{
            id = $unit.id
            title = $unit.title
            level = $level
            order = 1
            iconKey = $id.Replace('pack_', '').Replace('_01', '')
            lessonIds = $unit.lessonIds
            contentVersion = 1
        } | ConvertTo-Json -Depth 10 | Set-Content -Path (Join-Path $unitsDir "$($unit.id).json")
    }
    
    # Vocab manifest
    $vocabIds = $vocab | ForEach-Object { $_.id }
    $vocabIds | ConvertTo-Json | Set-Content -Path (Join-Path $vocabDir 'manifest.json')
    
    foreach ($v in $vocab) {
        $v | ConvertTo-Json -Depth 10 | Set-Content -Path (Join-Path $vocabDir "$($v.id).json")
    }
    
    # Lessons manifest
    $lessonIds = $lessons | ForEach-Object { $_.id }
    $lessonIds | ConvertTo-Json | Set-Content -Path (Join-Path $lessonsDir 'manifest.json')
    
    foreach ($l in $lessons) {
        $l | ConvertTo-Json -Depth 10 | Set-Content -Path (Join-Path $lessonsDir "$($l.id).json")
    }
    
    '[]' | Set-Content -Path (Join-Path $phrasesDir 'manifest.json')
    '[]' | Set-Content -Path (Join-Path $grammarDir 'manifest.json')
    
    Write-Host "Created $id"
}

# Pack Fruits
$fruitsUnits = @(
    @{ id = 'unit_fruits_1'; title = 'Common Fruits'; lessonIds = @('lesson_fruits_1', 'lesson_fruits_2', 'lesson_fruits_3') }
)
$fruitsVocab = @(
    @{ id = 'vocab_fruits_1'; word = 'Apple'; meaningId = 'apel'; pronunciationHint = 'ae-puhl'; imageKey = 'apple'; audioKey = 'apple'; example = @{ en = 'I eat an apple.'; id = 'Saya makan apel.' }; tags = @('fruit', 'starter'); difficulty = 1 },
    @{ id = 'vocab_fruits_2'; word = 'Banana'; meaningId = 'pisang'; pronunciationHint = 'buh-nan-uh'; imageKey = 'banana'; audioKey = 'banana'; example = @{ en = 'The banana is yellow.'; id = 'Pisang itu kuning.' }; tags = @('fruit', 'starter'); difficulty = 1 },
    @{ id = 'vocab_fruits_3'; word = 'Orange'; meaningId = 'jeruk'; pronunciationHint = 'awr-inj'; imageKey = 'orange'; audioKey = 'orange'; example = @{ en = 'I like orange juice.'; id = 'Saya suka jus jeruk.' }; tags = @('fruit', 'starter'); difficulty = 1 },
    @{ id = 'vocab_fruits_4'; word = 'Mango'; meaningId = 'mangga'; pronunciationHint = 'mang-goh'; imageKey = 'mango'; audioKey = 'mango'; example = @{ en = 'Mango is sweet.'; id = 'Mangga itu manis.' }; tags = @('fruit', 'starter'); difficulty = 1 }
)
$fruitsLessons = @(
    @{ id = 'lesson_fruits_1'; unitId = 'unit_fruits_1'; title = 'Apple & Banana'; objective = 'Learn fruit names'; objectiveId = 'obj_fruits_1'; estimatedMinutes = 5; order = 1; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_fruits_1' } }, @{ type = 0; payload = @{ itemId = 'vocab_fruits_2' } }); contentVersion = 1 },
    @{ id = 'lesson_fruits_2'; unitId = 'unit_fruits_1'; title = 'Orange & Mango'; objective = 'Learn more fruits'; objectiveId = 'obj_fruits_2'; estimatedMinutes = 5; order = 2; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_fruits_3' } }, @{ type = 0; payload = @{ itemId = 'vocab_fruits_4' } }); contentVersion = 1 },
    @{ id = 'lesson_fruits_3'; unitId = 'unit_fruits_1'; title = 'Fruit Matching'; objective = 'Match fruits to images'; objectiveId = 'obj_fruits_3'; estimatedMinutes = 5; order = 3; skills = @(1); steps = @(@{ type = 1; payload = @{ itemId = 'vocab_fruits_1' } }, @{ type = 1; payload = @{ itemId = 'vocab_fruits_2' } }); contentVersion = 1 }
)
CreatePack 'pack_fruits_01' 'Fruits & Colors' 'starter' $fruitsUnits $fruitsVocab $fruitsLessons

# Pack Colors
$colorsUnits = @(
    @{ id = 'unit_colors_1'; title = 'Basic Colors'; lessonIds = @('lesson_colors_1', 'lesson_colors_2', 'lesson_colors_3') }
)
$colorsVocab = @(
    @{ id = 'vocab_colors_1'; word = 'Red'; meaningId = 'merah'; pronunciationHint = 'red'; imageKey = 'red'; audioKey = 'red'; example = @{ en = 'The apple is red.'; id = 'Apelnya merah.' }; tags = @('color', 'starter'); difficulty = 1 },
    @{ id = 'vocab_colors_2'; word = 'Blue'; meaningId = 'biru'; pronunciationHint = 'bloo'; imageKey = 'blue'; audioKey = 'blue'; example = @{ en = 'The sky is blue.'; id = 'Langitnya biru.' }; tags = @('color', 'starter'); difficulty = 1 },
    @{ id = 'vocab_colors_3'; word = 'Yellow'; meaningId = 'kuning'; pronunciationHint = 'yel-oh'; imageKey = 'yellow'; audioKey = 'yellow'; example = @{ en = 'The sun is yellow.'; id = 'Matahari kuning.' }; tags = @('color', 'starter'); difficulty = 1 },
    @{ id = 'vocab_colors_4'; word = 'Green'; meaningId = 'hijau'; pronunciationHint = 'green'; imageKey = 'green'; audioKey = 'green'; example = @{ en = 'The grass is green.'; id = 'Rumputnya hijau.' }; tags = @('color', 'starter'); difficulty = 1 }
)
$colorsLessons = @(
    @{ id = 'lesson_colors_1'; unitId = 'unit_colors_1'; title = 'Red, Blue, Yellow'; objective = 'Learn primary colors'; objectiveId = 'obj_colors_1'; estimatedMinutes = 5; order = 1; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_colors_1' } }, @{ type = 0; payload = @{ itemId = 'vocab_colors_2' } }, @{ type = 0; payload = @{ itemId = 'vocab_colors_3' } }); contentVersion = 1 },
    @{ id = 'lesson_colors_2'; unitId = 'unit_colors_1'; title = 'Green, Orange, Purple'; objective = 'Learn more colors'; objectiveId = 'obj_colors_2'; estimatedMinutes = 5; order = 2; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_colors_4' } }); contentVersion = 1 },
    @{ id = 'lesson_colors_3'; unitId = 'unit_colors_1'; title = 'Color Matching'; objective = 'Match colors to objects'; objectiveId = 'obj_colors_3'; estimatedMinutes = 5; order = 3; skills = @(1); steps = @(@{ type = 1; payload = @{ itemId = 'vocab_colors_1' } }, @{ type = 1; payload = @{ itemId = 'vocab_colors_2' } }); contentVersion = 1 }
)
CreatePack 'pack_colors_01' 'Colors & Shapes' 'starter' $colorsUnits $colorsVocab $colorsLessons

# Pack Animals
$animalsUnits = @(
    @{ id = 'unit_animals_1'; title = 'Wild Animals'; lessonIds = @('lesson_animals_1', 'lesson_animals_2') }
)
$animalsVocab = @(
    @{ id = 'vocab_animals_1'; word = 'Lion'; meaningId = 'singa'; pronunciationHint = 'ly-uhn'; imageKey = 'lion'; audioKey = 'lion'; example = @{ en = 'The lion roars.'; id = 'Singa mengaum.' }; tags = @('animal', 'starter'); difficulty = 1 },
    @{ id = 'vocab_animals_2'; word = 'Elephant'; meaningId = 'gajah'; pronunciationHint = 'el-uh-fuhnt'; imageKey = 'elephant'; audioKey = 'elephant'; example = @{ en = 'The elephant is big.'; id = 'Gajah itu besar.' }; tags = @('animal', 'starter'); difficulty = 1 },
    @{ id = 'vocab_animals_3'; word = 'Tiger'; meaningId = 'harimau'; pronunciationHint = 'ty-ger'; imageKey = 'tiger'; audioKey = 'tiger'; example = @{ en = 'The tiger runs fast.'; id = 'Harimau lari cepat.' }; tags = @('animal', 'starter'); difficulty = 1 }
)
$animalsLessons = @(
    @{ id = 'lesson_animals_1'; unitId = 'unit_animals_1'; title = 'Lion & Elephant'; objective = 'Learn wild animals'; objectiveId = 'obj_animals_1'; estimatedMinutes = 5; order = 1; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_animals_1' } }, @{ type = 0; payload = @{ itemId = 'vocab_animals_2' } }); contentVersion = 1 },
    @{ id = 'lesson_animals_2'; unitId = 'unit_animals_1'; title = 'Tiger & More'; objective = 'More wild animals'; objectiveId = 'obj_animals_2'; estimatedMinutes = 5; order = 2; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_animals_3' } }); contentVersion = 1 }
)
CreatePack 'pack_animals_01' 'Animals & Nature' 'starter' $animalsUnits $animalsVocab $animalsLessons

# Pack Actions
$actionsUnits = @(
    @{ id = 'unit_actions_1'; title = 'Daily Actions'; lessonIds = @('lesson_actions_1', 'lesson_actions_2', 'lesson_actions_3') }
)
$actionsVocab = @(
    @{ id = 'vocab_actions_1'; word = 'Run'; meaningId = 'lari'; pronunciationHint = 'ruhn'; imageKey = 'run'; audioKey = 'run'; example = @{ en = 'I run fast.'; id = 'Saya lari cepat.' }; tags = @('action', 'beginner'); difficulty = 2 },
    @{ id = 'vocab_actions_2'; word = 'Jump'; meaningId = 'lompat'; pronunciationHint = 'juhmp'; imageKey = 'jump'; audioKey = 'jump'; example = @{ en = 'The cat can jump.'; id = 'Kucing bisa lompat.' }; tags = @('action', 'beginner'); difficulty = 2 },
    @{ id = 'vocab_actions_3'; word = 'Walk'; meaningId = 'jalan'; pronunciationHint = 'wawk'; imageKey = 'walk'; audioKey = 'walk'; example = @{ en = 'We walk to school.'; id = 'Kami jalan ke sekolah.' }; tags = @('action', 'beginner'); difficulty = 2 },
    @{ id = 'vocab_actions_4'; word = 'Eat'; meaningId = 'makan'; pronunciationHint = 'eet'; imageKey = 'eat'; audioKey = 'eat'; example = @{ en = 'I eat rice.'; id = 'Saya makan nasi.' }; tags = @('action', 'beginner'); difficulty = 2 }
)
$actionsLessons = @(
    @{ id = 'lesson_actions_1'; unitId = 'unit_actions_1'; title = 'Run, Jump, Walk'; objective = 'Learn movement verbs'; objectiveId = 'obj_actions_1'; estimatedMinutes = 5; order = 1; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_actions_1' } }, @{ type = 0; payload = @{ itemId = 'vocab_actions_2' } }, @{ type = 0; payload = @{ itemId = 'vocab_actions_3' } }); contentVersion = 1 },
    @{ id = 'lesson_actions_2'; unitId = 'unit_actions_1'; title = 'Eat, Drink, Sleep'; objective = 'Learn daily verbs'; objectiveId = 'obj_actions_2'; estimatedMinutes = 5; order = 2; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_actions_4' } }); contentVersion = 1 },
    @{ id = 'lesson_actions_3'; unitId = 'unit_actions_1'; title = 'Action Sentences'; objective = 'Build simple sentences'; objectiveId = 'obj_actions_3'; estimatedMinutes = 5; order = 3; skills = @(1, 3); steps = @(@{ type = 15; payload = @{ sentence = 'I run fast' } }, @{ type = 15; payload = @{ sentence = 'She eats rice' } }); contentVersion = 1 }
)
CreatePack 'pack_actions_01' 'Action Words' 'beginner' $actionsUnits $actionsVocab $actionsLessons

# Pack Family
$familyUnits = @(
    @{ id = 'unit_family_1'; title = 'My Family'; lessonIds = @('lesson_family_1', 'lesson_family_2', 'lesson_family_3') }
)
$familyVocab = @(
    @{ id = 'vocab_family_1'; word = 'Father'; meaningId = 'ayah'; pronunciationHint = 'fah-ther'; imageKey = 'father'; audioKey = 'father'; example = @{ en = 'My father is tall.'; id = 'Ayahku tinggi.' }; tags = @('family', 'beginner'); difficulty = 2 },
    @{ id = 'vocab_family_2'; word = 'Mother'; meaningId = 'ibu'; pronunciationHint = 'muh-ther'; imageKey = 'mother'; audioKey = 'mother'; example = @{ en = 'My mother cooks.'; id = 'Ibuku memasak.' }; tags = @('family', 'beginner'); difficulty = 2 },
    @{ id = 'vocab_family_3'; word = 'Sister'; meaningId = 'kakak perempuan'; pronunciationHint = 'sis-ter'; imageKey = 'sister'; audioKey = 'sister'; example = @{ en = 'My sister is kind.'; id = 'Kakakku baik.' }; tags = @('family', 'beginner'); difficulty = 2 },
    @{ id = 'vocab_family_4'; word = 'Brother'; meaningId = 'kakak laki-laki'; pronunciationHint = 'bruh-ther'; imageKey = 'brother'; audioKey = 'brother'; example = @{ en = 'My brother plays.'; id = 'Kakakku bermain.' }; tags = @('family', 'beginner'); difficulty = 2 }
)
$familyLessons = @(
    @{ id = 'lesson_family_1'; unitId = 'unit_family_1'; title = 'Father, Mother, Sister'; objective = 'Learn family members'; objectiveId = 'obj_family_1'; estimatedMinutes = 5; order = 1; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_family_1' } }, @{ type = 0; payload = @{ itemId = 'vocab_family_2' } }, @{ type = 0; payload = @{ itemId = 'vocab_family_3' } }); contentVersion = 1 },
    @{ id = 'lesson_family_2'; unitId = 'unit_family_1'; title = 'Brother, Grandpa, Grandma'; objective = 'Learn more family'; objectiveId = 'obj_family_2'; estimatedMinutes = 5; order = 2; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_family_4' } }); contentVersion = 1 },
    @{ id = 'lesson_family_3'; unitId = 'unit_family_1'; title = 'Family Matching'; objective = 'Match family members'; objectiveId = 'obj_family_3'; estimatedMinutes = 5; order = 3; skills = @(1); steps = @(@{ type = 1; payload = @{ itemId = 'vocab_family_1' } }, @{ type = 1; payload = @{ itemId = 'vocab_family_2' } }); contentVersion = 1 }
)
CreatePack 'pack_family_01' 'Family and Friends' 'beginner' $familyUnits $familyVocab $familyLessons

# Pack School
$schoolUnits = @(
    @{ id = 'unit_school_1'; title = 'At School'; lessonIds = @('lesson_school_1', 'lesson_school_2', 'lesson_school_3') }
)
$schoolVocab = @(
    @{ id = 'vocab_school_1'; word = 'Book'; meaningId = 'buku'; pronunciationHint = 'book'; imageKey = 'book'; audioKey = 'book'; example = @{ en = 'I read a book.'; id = 'Saya membaca buku.' }; tags = @('school', 'explorer'); difficulty = 3 },
    @{ id = 'vocab_school_2'; word = 'Pen'; meaningId = 'pena'; pronunciationHint = 'pen'; imageKey = 'pen'; audioKey = 'pen'; example = @{ en = 'I write with a pen.'; id = 'Saya menulis dengan pena.' }; tags = @('school', 'explorer'); difficulty = 3 },
    @{ id = 'vocab_school_3'; word = 'Desk'; meaningId = 'meja'; pronunciationHint = 'desk'; imageKey = 'desk'; audioKey = 'desk'; example = @{ en = 'My desk is clean.'; id = 'Mejaku bersih.' }; tags = @('school', 'explorer'); difficulty = 3 },
    @{ id = 'vocab_school_4'; word = 'Chair'; meaningId = 'kursi'; pronunciationHint = 'chair'; imageKey = 'chair'; audioKey = 'chair'; example = @{ en = 'I sit on a chair.'; id = 'Saya duduk di kursi.' }; tags = @('school', 'explorer'); difficulty = 3 }
)
$schoolLessons = @(
    @{ id = 'lesson_school_1'; unitId = 'unit_school_1'; title = 'Classroom Objects'; objective = 'Learn school items'; objectiveId = 'obj_school_1'; estimatedMinutes = 5; order = 1; skills = @(1); steps = @(@{ type = 0; payload = @{ itemId = 'vocab_school_1' } }, @{ type = 0; payload = @{ itemId = 'vocab_school_2' } }, @{ type = 0; payload = @{ itemId = 'vocab_school_3' } }, @{ type = 0; payload = @{ itemId = 'vocab_school_4' } }); contentVersion = 1 },
    @{ id = 'lesson_school_2'; unitId = 'unit_school_1'; title = 'School Subjects'; objective = 'Learn subjects'; objectiveId = 'obj_school_2'; estimatedMinutes = 5; order = 2; skills = @(1); steps = @(); contentVersion = 1 },
    @{ id = 'lesson_school_3'; unitId = 'unit_school_1'; title = 'School Activities'; objective = 'School sentences'; objectiveId = 'obj_school_3'; estimatedMinutes = 5; order = 3; skills = @(1, 3); steps = @(@{ type = 15; payload = @{ sentence = 'I read a book' } }, @{ type = 15; payload = @{ sentence = 'We study English' } }); contentVersion = 1 }
)
CreatePack 'pack_school_01' 'School Life' 'explorer' $schoolUnits $schoolVocab $schoolLessons

Write-Host "All packs created!"