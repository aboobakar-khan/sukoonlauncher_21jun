# Indonesian religious content and source review

## Scope and status

This review accompanies the Indonesian translations of existing English UI
resources. It does not authenticate the original Arabic datasets, certify
religious rulings, or constitute native-speaker or scholarly approval. No human
Indonesian-speaking Muslim scholar has reviewed this implementation.

The Indonesian resource is translated from English, not Arabic. Prayer names
use **Subuh, Zuhur, Asar, Magrib, Isya**. Other UI terms use **salat, sunah, qada,
zikir, hadis, azan, selawat, Al-Qur'an**. Sacred Arabic text, verse references,
source names, stored religious content and prayer calculations are unchanged.

## Explicit source-language fallbacks in the second resource batch

No new Indonesian translation of sacred quotations or unverified reward claims
has been authored for these resource strings:

| Key | Treatment and reason |
| --- | --- |
| `prayerNafilIshraqDesc` | Existing English statement and Tirmidhi attribution retained after `Terjemahan sumber (Inggris):`; the specific Hajj/Umrah reward needs an exact source and scholarly review. |
| `prayerNafilAwwabinDesc` | Existing English quotation/reward retained after `Terjemahan sumber (Inggris):`; its grading, number of rakaat and claimed 12-year reward require verification. |
| `bismillahMeaning` | Existing English rendering retained after `Terjemahan sumber (Inggris):`; no claim of a newly verified Indonesian Qur'an rendering. |
| `libraryContentLabel62` | Existing `Darood Lakhi (100,000 rewards)` retained after `Judul sumber (Inggris):`; the 100,000 reward claim and attribution require review. |

The first translation batch may contain additional documented fallbacks. Consult
the glossary and final coverage report for the combined inventory.

## Contextual title decisions

- `libraryContentLabel53`, whose English title is "Nullifying Dua", is displayed
  as **Doa setelah salat**. The underlying `after_salah_5` source entry is an
  after-prayer supplication beginning "Allahumma la mani'a". A literal
  "doa pembatal" would wrongly imply that the supplication nullifies an act.
  The supplication, Arabic, translation, citation and behavior remain untouched.
- **Mode ibadah** refers to Deen Mode. It is distinct from **Mode fokus** and
  **Mode tenang**. **Catatan qada salat** tracks make-up prayers; it is not a
  label for voluntary/sunah prayers.
- Names of hadith books, narrators and named visual themes (for example, Nord)
  remain proper names. Technical **RTL** remains the concise direction badge.
- The app's education feature uses **pertanyaan pelajaran** for "Academic
  Doubts"; translating this as religious doubt would misrepresent the feature.

## Religious content requiring qualified human review

1. Existing nafl prayer descriptions, especially Ishraq/Awwabin timing,
   repetition counts, claimed rewards and the statement that Chasht/Duha is the
   prayer of Awwabin. The translated UI does not independently validate these.
2. Qada estimation assumptions (balig, frequency, lighter/middle/higher
   estimates), automatic addition of missed prayers and all normative wording.
   Estimation styles are app estimates, not fatwas.
3. Titles and source classifications for the bundled Hisnul Muslim entries,
   especially Ramadan-specific additions 91–102, Qunut Witir, suhoor duas,
   Friday-specific salawat, and the attributed "best"/"most authentic" labels.
4. Existing traditional Darood/selawat entries, their naming (Lakhi, Tunjina,
   Nariyah), prescribed repetition counts, and reward/authenticity claims.
5. Existing rank/"Barakah" scores are app activity summaries. Their wording
   must not be presented as a religious judgment, measurement of divine reward,
   or a guaranteed outcome of worship.

## Dataset provenance and licensing

No Indonesian Qur'an, tafsir, hadith or supplication dataset was added. Recognized
sources such as Kemenag must be checked for exact edition, attribution and
redistribution permission before any future dataset is bundled. A website being
publicly readable does not itself grant a redistribution license.

Existing English resource credits assert "public domain" Qur'an sources without
identifying the exact dataset and license. That is a pre-existing assertion,
not a verified licensing conclusion of this localization work. The Indonesian
credits preserve its meaning; the owner should validate and replace vague source
attributions with exact edition/license metadata separately.

The app's existing source-language notices for book and calendar material are
translated into Indonesian. UI localization does not change a book's selected
language or imply that an English religious dataset is Indonesian.

## Existing nonreligious source assertions requiring owner review

The Indonesian privacy/credits resources retain the English source's dates,
refund periods, processor names, contact details, legal jurisdiction and factual
claims. They have not received legal review. In particular, source claims that
location never leaves the device, local storage is encrypted, and third-party
embedded video transmits no personal data should be checked against the actual
implementation. Translation must not be mistaken for validation of those
pre-existing statements. Donation currency and amounts have not been changed.

## Resource checks performed

The second batch contains 1,025 nonempty Indonesian messages for exactly the
1,025 assigned English keys. A parser comparison checks every ICU argument name,
argument type and plural/select branch set against the English source. These
checks validate structure, not human linguistic or religious approval.
