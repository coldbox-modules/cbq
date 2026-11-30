# v7.2.2
## 30 Nov 2026 — 16:11:45 UTC

### fix

+ __db:__ resolve queue persistence regressions
 ([cb9c917](https://github.com/coldbox-modules/cbq/commit/cb9c917ec1b55792425fd89958d9fe7efbf5ffef))

### other

+ __\*:__ Merge pull request #49 from coldbox-modules/fix/open-issues-45-48 ([dcf96a5](https://github.com/coldbox-modules/cbq/commit/dcf96a50df29c754ddf9f1d8ef149294a34cc8be))


# v7.2.1
## 18 Nov 2026 — 18:41:26 UTC

### fix

+ __db:__ isolate concurrent queue watcher polls
 ([9a8b967](https://github.com/coldbox-modules/cbq/commit/9a8b9672d4b9ad7d70576b175af248b261ed5bcf))

### other

+ __\*:__ Merge pull request #44 from coldbox-modules/fix/concurrent-db-polls ([b018663](https://github.com/coldbox-modules/cbq/commit/b018663387e373ecc36f3c67f181656406fc81ff))


# v7.2.0
## 18 Nov 2026 — 16:03:05 UTC

### feat

+ __queue:__ support larger PostgreSQL dispatch batches ([4e73f1f](https://github.com/coldbox-modules/cbq/commit/4e73f1fdafa0b86c38ea09fdddfc60bf7bbbd68b))

### test

+ __queue:__ make bulk capacity contracts portable across engines ([899e0f1](https://github.com/coldbox-modules/cbq/commit/899e0f15db8385ad03388ee34ccf0b57bed2e91a))


# v7.1.0
## 25 Oct 2026 — 19:49:37 UTC

### feat

+ __telemetry:__ add queue health snapshots ([6812c15](https://github.com/coldbox-modules/cbq/commit/6812c150fe5527b3adadf43d70f9a2fe4e6bc52e))


# v7.0.2
## 04 Oct 2026 — 09:41:27 UTC

### other

+ __\*:__ Merge pull request #40 from coldbox-modules/fix/observe-bulk-tail ([ac7beb7](https://github.com/coldbox-modules/cbq/commit/ac7beb749f07ce3afe4b8fbc438239bca952988d))
+ __\*:__ fix: preserve the provider bulk API for partial chunks
 ([5a06ee8](https://github.com/coldbox-modules/cbq/commit/5a06ee872012f996e1fbf95e71846eb259e49c96))
+ __\*:__ fix: observe publication results for the final partial bulk chunk
 ([0efe27e](https://github.com/coldbox-modules/cbq/commit/0efe27ee2d3ae8eb4d6096045c8fe63035fa8fec))


# v7.0.1
## 04 Oct 2026 — 09:22:47 UTC

### other

+ __\*:__ feat: Add observability hooks ([ff37570](https://github.com/coldbox-modules/cbq/commit/ff375702336f8a36b9ac3d94120b89f1bb6b880c))
+ __\*:__ Merge branch 'main' into feat/observability-hooks ([084b82a](https://github.com/coldbox-modules/cbq/commit/084b82aac3f9cf903c6b5382e417c9e111cab2e6))
+ __\*:__ Fix cross-engine observation assertions and isolate SQL compilation mocks
 ([89fb36a](https://github.com/coldbox-modules/cbq/commit/89fb36a3996bdce8c351dca7dbb2bf70bfe83d6d))
+ __\*:__ Pin stable formatter and check formatting without automated commits
 ([c47db61](https://github.com/coldbox-modules/cbq/commit/c47db613e467056c0f982e56827cdf5936515881))
+ __\*:__ Apply cfformat changes
 ([a96190c](https://github.com/coldbox-modules/cbq/commit/a96190ca352b41bf91dcb1684a8b96dac74d6ef0))
+ __\*:__ Report observer and recovery failures without altering queue outcomes
 ([3498239](https://github.com/coldbox-modules/cbq/commit/34982390cd613435e02ad2b28d14a3cc10eec19a))
+ __\*:__ Apply cfformat changes
 ([a04aca1](https://github.com/coldbox-modules/cbq/commit/a04aca1ae33397f91956d21df6767afce43834a5))
+ __\*:__ Apply cfformat changes
 ([ea0eb14](https://github.com/coldbox-modules/cbq/commit/ea0eb148c2e8e1e8ba6ec9d56ac56c4984e31958))
+ __\*:__ Apply cfformat changes
 ([f59a643](https://github.com/coldbox-modules/cbq/commit/f59a643d2391d7ff7ec4ae64461adf1fb76e6b18))
+ __\*:__ Apply cfformat changes
 ([492fcb4](https://github.com/coldbox-modules/cbq/commit/492fcb44b12b167eec66f6f388ca974834f4b56f))
+ __\*:__ Apply cfformat changes
 ([375a3d0](https://github.com/coldbox-modules/cbq/commit/375a3d05514da810052d3ffd0107c595ffd9bd17))
+ __\*:__ Apply cfformat changes
 ([6cb30ca](https://github.com/coldbox-modules/cbq/commit/6cb30caafd31186dcde785aba5d28e8b1fdce96f))
+ __\*:__ Apply cfformat changes
 ([b9e1adc](https://github.com/coldbox-modules/cbq/commit/b9e1adc197fe3716054dc6e46abf0eeb89dc44c3))
+ __\*:__ feat: expose observational publish and worker attempt boundaries
 ([ca5fcdc](https://github.com/coldbox-modules/cbq/commit/ca5fcdc478d3f9403ff445a6b13f65c406797a1e))


# v7.0.0
## 09 Sep 2026 — 03:19:55 UTC

### BREAKING

+ __batches:__ count each terminal job result once ([7db843d](https://github.com/coldbox-modules/cbq/commit/7db843d3d6fba142b214ec8171b2de0d69c758f5))

### feat

+ __db:__ configure native polling interval per connection ([d877cc7](https://github.com/coldbox-modules/cbq/commit/d877cc72f6166ce5d16704e1e360801ebb974dfe))

### fix

+ __workers:__ preserve jobs with unknown mappings ([84ffcc7](https://github.com/coldbox-modules/cbq/commit/84ffcc7880715fe70f43a7769518945c4a3852f9))

### other

+ __\*:__ Merge pull request #38 from coldbox-modules/next ([95b54b2](https://github.com/coldbox-modules/cbq/commit/95b54b25be84028813747d791ca3f45a5d1aefc5))
+ __\*:__ docs: explain database and batch runtime requirements ([fad884a](https://github.com/coldbox-modules/cbq/commit/fad884a6398f4341bdc3c91e8b473337b6420536))
+ __\*:__ feat: Add opt-in batched database enqueueing ([16447da](https://github.com/coldbox-modules/cbq/commit/16447da876f4aaa05569b425b7dd1b039d277c66))
+ __\*:__ perf: Bind DB queue names and job payloads as text ([628a6e3](https://github.com/coldbox-modules/cbq/commit/628a6e34b5fc76785d2645eac8011b20fd31274c))
+ __\*:__ fix: Widen persisted job execution counts for long-lived retries ([b58669a](https://github.com/coldbox-modules/cbq/commit/b58669acec495d74b5145d6e0a58da72c9adda4f))
+ __\*:__ fix: Fence DB callbacks to their execution attempt ([fa380f7](https://github.com/coldbox-modules/cbq/commit/fa380f7035d749b87983fc0980ba5e41958cbd80))
+ __\*:__ ci: run pull request checks targeting next
 ([954b41e](https://github.com/coldbox-modules/cbq/commit/954b41e279a0a44c08416c80f19807d1145a6698))


# v6.0.2
## 09 Sep 2026 — 01:23:06 UTC

### other

+ __\*:__ fix: Count DB job attempts once per execution ([610d1db](https://github.com/coldbox-modules/cbq/commit/610d1dbb345e15885cb266aec9d2b0c601e9ee21))


# v6.0.1
## 08 Sep 2026 — 04:17:15 UTC

### fix

+ __DBProvder:__ Fix reservation ordering on Postgres ([019774b](https://github.com/coldbox-modules/cbq/commit/019774b4bbe3eb1267c6a84226e61a135eb40f06))


# v6.0.0
## 20 Jul 2026 — 19:38:26 UTC

### BREAKING

+ __batches:__ require successfulJobs for batch counts ([6c8d8c4](https://github.com/coldbox-modules/cbq/commit/6c8d8c468770c2e5b927c3d5ae559920594149b1))


# v5.0.9
## 20 Jul 2026 — 19:31:20 UTC

### other

+ __\*:__ fix!: require successfulJobs for batch counts ([63ecb6e](https://github.com/coldbox-modules/cbq/commit/63ecb6e0582c53ccc797410b19b4bf81e72d94a0))


# v5.0.8
## 16 Jul 2026 — 17:13:24 UTC

### fix

+ __ColdBoxAsyncProvider:__ Compose the `marshalJob` future with the delay future
 ([dfd6102](https://github.com/coldbox-modules/cbq/commit/dfd6102ec0cb3d6ab11330140a43c608c5bd27a2))
+ __LogFailedJobsInterceptor:__ Insert nulls when no exception information
 ([3f62908](https://github.com/coldbox-modules/cbq/commit/3f629084a4dc211180a862042a41a636d519d5e7))

### other

+ __\*:__ Fix DB provider orphan reservation locking
 ([ae6b23d](https://github.com/coldbox-modules/cbq/commit/ae6b23dc94531d1c24b41fce2debac229b2cd499))
+ __\*:__ v6.0.0-beta.5
 ([ce43ca1](https://github.com/coldbox-modules/cbq/commit/ce43ca169bcc7b913add938a1bd4d65f84e81547))
+ __\*:__ Fix DB max attempts failure logging
 ([7ca5f8d](https://github.com/coldbox-modules/cbq/commit/7ca5f8d8b2f5cb384b5da9f03ee949cfd080775c))
+ __\*:__ v6.0.0-beta.4
 ([43fc2b5](https://github.com/coldbox-modules/cbq/commit/43fc2b53976a823f5e06748dd3c7b24c864cedd2))
+ __\*:__ chore: include test model fixtures in cfformat script ([8e98a09](https://github.com/coldbox-modules/cbq/commit/8e98a09eb1b577c35ce35699def17b0470821410))
+ __\*:__ Apply cfformat changes
 ([7046e69](https://github.com/coldbox-modules/cbq/commit/7046e6984acf749a59cf47003b03cff21033737c))
+ __\*:__ test: use real subclass fixture to test releaseJob-throws path ([bef5b30](https://github.com/coldbox-modules/cbq/commit/bef5b30108ccb62395b42d3a58eb6425dee5fa09))
+ __\*:__ test: assert markJobFailed called (not DB row) when releaseJob throws ([f639c98](https://github.com/coldbox-modules/cbq/commit/f639c98a3e5190952feceffbca2c6e04fe307776))
+ __\*:__ refactor: extract processLockedRecord for testability and add max-attempts integration tests ([b241236](https://github.com/coldbox-modules/cbq/commit/b2412363cc708cb699e35ae190e7f93da3e106a1))
+ __\*:__ fix: configure mysql8 auth plugin in workflow step
 ([d0f6627](https://github.com/coldbox-modules/cbq/commit/d0f662711b13c4f3429656cfc96a3e4d2f8c955e))
+ __\*:__ fix: set mysql8 test user auth plugin via init script
 ([76e4553](https://github.com/coldbox-modules/cbq/commit/76e455398aaaf86d32d858ef487630be31eeb07b))
+ __\*:__ fix: remove invalid mysql docker flag in workflow services
 ([03a33c8](https://github.com/coldbox-modules/cbq/commit/03a33c8fa678478d9e18767b7d731031a18da2ed))
+ __\*:__ chore: upgrade CI to MySQL 8 and re-enable skip locked
 ([0e7e077](https://github.com/coldbox-modules/cbq/commit/0e7e0777885f1320d069a0da2b4ada4b90289b1c))
+ __\*:__ fix: remove skip locked from DB timeout watcher query
 ([ce249d2](https://github.com/coldbox-modules/cbq/commit/ce249d2303779aa12e0041e36b179ea89dcc862b))
+ __\*:__ fix: set job attempt count in ColdBoxAsyncProvider and tighten tryToLockRecords guard ([c5d465d](https://github.com/coldbox-modules/cbq/commit/c5d465d7fa27c2886250279ea5e3a7b6be93e611))
+ __\*:__ fix: use availableDate instead of reservedDate for timeout watcher ([2a28ef8](https://github.com/coldbox-modules/cbq/commit/2a28ef8b894e2da66bd09230ff8eaea882015cb1))
+ __\*:__ Do not change `failedJobIds` except for incrementing failed jobs
 ([9ee8593](https://github.com/coldbox-modules/cbq/commit/9ee859391c139872d7e8da81de686a92c5c05e04))
+ __\*:__ Apply cfformat changes
 ([5772b0a](https://github.com/coldbox-modules/cbq/commit/5772b0a72313203831e1cfa6206ab281deeedcf8))
+ __\*:__ breaking: require successfulJobs and add batch count coverage
 ([123e95d](https://github.com/coldbox-modules/cbq/commit/123e95d0f75e13f823692b36687dba0afec32ca9))
+ __\*:__ test: load lib jars in test app and require time UUID generator
 ([32e619d](https://github.com/coldbox-modules/cbq/commit/32e619d27fd3599a28c21fa0092539023692efc5))
+ __\*:__ fix: make batch name optional and nullable
 ([eafde20](https://github.com/coldbox-modules/cbq/commit/eafde200d70a76cc762ad45bc5830109bdac82d2))
+ __\*:__ fix: complete batches correctly when jobs end in failure
 ([48cf9b3](https://github.com/coldbox-modules/cbq/commit/48cf9b36e266aa1d9eb0969144751a041f6edfa5))
+ __\*:__ Apply cfformat changes
 ([f645060](https://github.com/coldbox-modules/cbq/commit/f6450602d6024ed23fcea30629dd5e7c5f9bdb5c))
+ __\*:__ fix: configure mysql8 auth plugin in workflow step
 ([afe2e04](https://github.com/coldbox-modules/cbq/commit/afe2e048e9f155fd432fdd74cf425a9c6893479a))
+ __\*:__ fix: set mysql8 test user auth plugin via init script
 ([2320e5d](https://github.com/coldbox-modules/cbq/commit/2320e5d24f6ef5885aadecb1f02af1338847cad9))
+ __\*:__ fix: remove invalid mysql docker flag in workflow services
 ([202c5d3](https://github.com/coldbox-modules/cbq/commit/202c5d3afbcca091894d59a5e61cc77805357013))
+ __\*:__ chore: upgrade CI to MySQL 8 and re-enable skip locked
 ([8574754](https://github.com/coldbox-modules/cbq/commit/8574754aa681491b7bd8e1f80d080e903dbd85b1))
+ __\*:__ fix: remove skip locked from DB timeout watcher query
 ([7ea7222](https://github.com/coldbox-modules/cbq/commit/7ea7222b1742570c8e7f4d6bd0a4ddfeb7fd1de7))
+ __\*:__ 6.0.0-beta.3
 ([aa8bce1](https://github.com/coldbox-modules/cbq/commit/aa8bce1c0d05eebb582887b43cd03ea1be8699d9))
+ __\*:__ fix: set job attempt count in ColdBoxAsyncProvider and tighten tryToLockRecords guard ([4d012f6](https://github.com/coldbox-modules/cbq/commit/4d012f685d65c3a88cde14b5825b7c158a54bd85))
+ __\*:__ v6.0.0-beta.2
 ([3f93107](https://github.com/coldbox-modules/cbq/commit/3f931078da01dcc3573b4f850be24ed752f98e66))
+ __\*:__ fix: use availableDate instead of reservedDate for timeout watcher ([c7a32e2](https://github.com/coldbox-modules/cbq/commit/c7a32e293da1f38de09c069d85a44cfa7a5e7e00))
+ __\*:__ v6.0.0-beta.1
 ([3b36a73](https://github.com/coldbox-modules/cbq/commit/3b36a7378bb412914ee4748271e2d5e07dad1092))
+ __\*:__ Do not change `failedJobIds` except for incrementing failed jobs
 ([9389595](https://github.com/coldbox-modules/cbq/commit/9389595beaba32ab2257634a61b500d21a0ae358))
+ __\*:__ Apply cfformat changes
 ([53655da](https://github.com/coldbox-modules/cbq/commit/53655dadb21bf4836d4f66c479670c7f8bbce14a))
+ __\*:__ breaking: require successfulJobs and add batch count coverage
 ([6245c23](https://github.com/coldbox-modules/cbq/commit/6245c2342cd7670c4d7203f3135a5398b9fc2a08))
+ __\*:__ test: load lib jars in test app and require time UUID generator
 ([b1e529b](https://github.com/coldbox-modules/cbq/commit/b1e529bacff771394040eecc637c8e8c1a1137cf))
+ __\*:__ fix: make batch name optional and nullable
 ([1f13780](https://github.com/coldbox-modules/cbq/commit/1f1378001ec363325fd53108ff247b84ef954eb6))
+ __\*:__ fix: complete batches correctly when jobs end in failure
 ([eb25679](https://github.com/coldbox-modules/cbq/commit/eb25679f9c78a9971a7e00531e74773d424483e6))
+ __\*:__ test: reproduce missing batch finally dispatch on terminal failure
 ([16149b6](https://github.com/coldbox-modules/cbq/commit/16149b614303aee4f205338b0c3fb010170d2054))
+ __\*:__ fix: use CF_SQL_LONGVARCHAR for LONGTEXT columns in LogFailedJobsInterceptor ([45d1a05](https://github.com/coldbox-modules/cbq/commit/45d1a05b77ba68baf73da813cc73b889bb1bd9f7))
+ __\*:__ fix: address Copilot review feedback on PR #26 ([ae64039](https://github.com/coldbox-modules/cbq/commit/ae640390186f838599662d3b94adc36119158410))
+ __\*:__ chore: include test model fixtures in cfformat script ([1d48bb7](https://github.com/coldbox-modules/cbq/commit/1d48bb785d328e99ddd49239e0c5a8f29514fce1))
+ __\*:__ Apply cfformat changes
 ([8efbcfe](https://github.com/coldbox-modules/cbq/commit/8efbcfea0e8aa27581d97c3a1d4861b3c7df45bd))
+ __\*:__ test: use real subclass fixture to test releaseJob-throws path ([e689770](https://github.com/coldbox-modules/cbq/commit/e689770277d66035e8ab14a0d5ea3d0c396bc872))
+ __\*:__ test: assert markJobFailed called (not DB row) when releaseJob throws ([6e21c1e](https://github.com/coldbox-modules/cbq/commit/6e21c1eaa923bc5ea155dd5b3e311e675ac6fe8b))
+ __\*:__ fix: guard releaseJob-failure log call so markJobFailed always runs ([75e8ba7](https://github.com/coldbox-modules/cbq/commit/75e8ba78b02f2c75f373ad0402456657f99ad6bf))
+ __\*:__ refactor: extract processLockedRecord for testability and add max-attempts integration tests ([5b6621c](https://github.com/coldbox-modules/cbq/commit/5b6621c615005b080af28f209168b5321d29ab17))
+ __\*:__ fix: harden marshalJob exception handler against swallowed failures ([5b90fe2](https://github.com/coldbox-modules/cbq/commit/5b90fe2487b566d53573014a9b972fac8e6a1ef2))
+ __\*:__ fix: guard against runaway retries in DBProvider pickup loop ([4eaa820](https://github.com/coldbox-modules/cbq/commit/4eaa820de5361918dcafd620dd146e2a59f7b560))
+ __\*:__ fix: correct excpetion typo in SyncProvider onFailure invocation ([6e62358](https://github.com/coldbox-modules/cbq/commit/6e62358cccf944276c4b088b4ef1a5363b774edc))
+ __\*:__ fix: protect finally job dispatch from then/catch job failures ([fc8a450](https://github.com/coldbox-modules/cbq/commit/fc8a450f7f67c02369f7ef6ced02a2f7a318be01))
+ __\*:__ fix: configure mysql8 auth plugin in workflow step
 ([ef5cb87](https://github.com/coldbox-modules/cbq/commit/ef5cb8784c9c806f0011310562bb58beb3685e3b))
+ __\*:__ fix: set mysql8 test user auth plugin via init script
 ([b15e82a](https://github.com/coldbox-modules/cbq/commit/b15e82aeb65c67c20ce32019fbb96a3a7b00b7cd))
+ __\*:__ fix: remove invalid mysql docker flag in workflow services
 ([f0137f4](https://github.com/coldbox-modules/cbq/commit/f0137f4a210790936616b19f5610aae4ae98609b))
+ __\*:__ chore: upgrade CI to MySQL 8 and re-enable skip locked
 ([2b6ccd8](https://github.com/coldbox-modules/cbq/commit/2b6ccd8ae7b9f35593e2705c67868d9cf9fabe4d))
+ __\*:__ fix: remove skip locked from DB timeout watcher query
 ([c503359](https://github.com/coldbox-modules/cbq/commit/c503359c35f1cb51a3ad69dc4bccdec76b3f777e))
+ __\*:__ 6.0.0-beta.3
 ([6c0fc90](https://github.com/coldbox-modules/cbq/commit/6c0fc902bc95978b055b3fee13a2aea10fe79658))
+ __\*:__ fix: set job attempt count in ColdBoxAsyncProvider and tighten tryToLockRecords guard ([925b8bb](https://github.com/coldbox-modules/cbq/commit/925b8bb81e51e52969922336c1bf298e9ab1e79e))
+ __\*:__ test: verify timeout watcher respects job-specific timeout over pool timeout ([5b477d5](https://github.com/coldbox-modules/cbq/commit/5b477d50dd8bdee44c536665f27ae4c7f9488ce6))
+ __\*:__ v6.0.0-beta.2
 ([22766cb](https://github.com/coldbox-modules/cbq/commit/22766cb73dec6e9c79e67d4f11d4132785a6f8d0))
+ __\*:__ chore: add interceptors to cfformat scripts ([3c390ac](https://github.com/coldbox-modules/cbq/commit/3c390ac58f5d27dbba1e9beab85933b44a5f03d4))
+ __\*:__ fix: use availableDate instead of reservedDate for timeout watcher ([c302ee0](https://github.com/coldbox-modules/cbq/commit/c302ee08cea608cc130d98473b2d11cf82343813))
+ __\*:__ fix: handle complex stackTrace objects in LogFailedJobsInterceptor ([e665fa9](https://github.com/coldbox-modules/cbq/commit/e665fa9102bdf1236d299fab8ec9e571e51d467b))
+ __\*:__ v6.0.0-beta.1
 ([cef8a75](https://github.com/coldbox-modules/cbq/commit/cef8a75851c85391cb2689af2cb90ca4be9e6732))
+ __\*:__ Do not change `failedJobIds` except for incrementing failed jobs
 ([ac8eaf0](https://github.com/coldbox-modules/cbq/commit/ac8eaf00bf0b7a260a13acf5e5a7bc90c1de6e4b))
+ __\*:__ Apply cfformat changes
 ([333b7c9](https://github.com/coldbox-modules/cbq/commit/333b7c9c48351064648a69803058925ae00c9863))
+ __\*:__ breaking: require successfulJobs and add batch count coverage
 ([bd3a6d4](https://github.com/coldbox-modules/cbq/commit/bd3a6d4072d2327b8b0eabcf24fd9bf1ed014b80))
+ __\*:__ test: load lib jars in test app and require time UUID generator
 ([cd5caff](https://github.com/coldbox-modules/cbq/commit/cd5caff187c75914f775638d5eee65edc8ecd16c))
+ __\*:__ fix: make batch name optional and nullable
 ([2402bbc](https://github.com/coldbox-modules/cbq/commit/2402bbc6a2bc6a7ca7a4fefa0acc5278905ec1d1))
+ __\*:__ fix: complete batches correctly when jobs end in failure
 ([278aef1](https://github.com/coldbox-modules/cbq/commit/278aef1428932324e2f16063a858f2e060987820))
+ __\*:__ test: reproduce missing batch finally dispatch on terminal failure
 ([8981547](https://github.com/coldbox-modules/cbq/commit/8981547be1c8ce14ab8feffbbf2a3958a03c9bf7))


# v5.0.8
## 20 Apr 2026 — 21:58:55 UTC

### fix

+ __ColdBoxAsyncProvider:__ Compose the `marshalJob` future with the delay future
 ([dfd6102](https://github.com/coldbox-modules/cbq/commit/dfd6102ec0cb3d6ab11330140a43c608c5bd27a2))
+ __LogFailedJobsInterceptor:__ Insert nulls when no exception information
 ([3f62908](https://github.com/coldbox-modules/cbq/commit/3f629084a4dc211180a862042a41a636d519d5e7))

### other

+ __\*:__ fix: use CF_SQL_LONGVARCHAR for LONGTEXT columns in LogFailedJobsInterceptor ([45d1a05](https://github.com/coldbox-modules/cbq/commit/45d1a05b77ba68baf73da813cc73b889bb1bd9f7))
+ __\*:__ fix: address Copilot review feedback on PR #26 ([ae64039](https://github.com/coldbox-modules/cbq/commit/ae640390186f838599662d3b94adc36119158410))
+ __\*:__ chore: include test model fixtures in cfformat script ([1d48bb7](https://github.com/coldbox-modules/cbq/commit/1d48bb785d328e99ddd49239e0c5a8f29514fce1))
+ __\*:__ Apply cfformat changes
 ([8efbcfe](https://github.com/coldbox-modules/cbq/commit/8efbcfea0e8aa27581d97c3a1d4861b3c7df45bd))
+ __\*:__ test: use real subclass fixture to test releaseJob-throws path ([e689770](https://github.com/coldbox-modules/cbq/commit/e689770277d66035e8ab14a0d5ea3d0c396bc872))
+ __\*:__ test: assert markJobFailed called (not DB row) when releaseJob throws ([6e21c1e](https://github.com/coldbox-modules/cbq/commit/6e21c1eaa923bc5ea155dd5b3e311e675ac6fe8b))
+ __\*:__ fix: guard releaseJob-failure log call so markJobFailed always runs ([75e8ba7](https://github.com/coldbox-modules/cbq/commit/75e8ba78b02f2c75f373ad0402456657f99ad6bf))
+ __\*:__ refactor: extract processLockedRecord for testability and add max-attempts integration tests ([5b6621c](https://github.com/coldbox-modules/cbq/commit/5b6621c615005b080af28f209168b5321d29ab17))
+ __\*:__ fix: harden marshalJob exception handler against swallowed failures ([5b90fe2](https://github.com/coldbox-modules/cbq/commit/5b90fe2487b566d53573014a9b972fac8e6a1ef2))
+ __\*:__ fix: guard against runaway retries in DBProvider pickup loop ([4eaa820](https://github.com/coldbox-modules/cbq/commit/4eaa820de5361918dcafd620dd146e2a59f7b560))
+ __\*:__ fix: correct excpetion typo in SyncProvider onFailure invocation ([6e62358](https://github.com/coldbox-modules/cbq/commit/6e62358cccf944276c4b088b4ef1a5363b774edc))
+ __\*:__ fix: protect finally job dispatch from then/catch job failures ([fc8a450](https://github.com/coldbox-modules/cbq/commit/fc8a450f7f67c02369f7ef6ced02a2f7a318be01))
+ __\*:__ fix: configure mysql8 auth plugin in workflow step
 ([ef5cb87](https://github.com/coldbox-modules/cbq/commit/ef5cb8784c9c806f0011310562bb58beb3685e3b))
+ __\*:__ fix: set mysql8 test user auth plugin via init script
 ([b15e82a](https://github.com/coldbox-modules/cbq/commit/b15e82aeb65c67c20ce32019fbb96a3a7b00b7cd))
+ __\*:__ fix: remove invalid mysql docker flag in workflow services
 ([f0137f4](https://github.com/coldbox-modules/cbq/commit/f0137f4a210790936616b19f5610aae4ae98609b))
+ __\*:__ chore: upgrade CI to MySQL 8 and re-enable skip locked
 ([2b6ccd8](https://github.com/coldbox-modules/cbq/commit/2b6ccd8ae7b9f35593e2705c67868d9cf9fabe4d))
+ __\*:__ fix: remove skip locked from DB timeout watcher query
 ([c503359](https://github.com/coldbox-modules/cbq/commit/c503359c35f1cb51a3ad69dc4bccdec76b3f777e))
+ __\*:__ 6.0.0-beta.3
 ([6c0fc90](https://github.com/coldbox-modules/cbq/commit/6c0fc902bc95978b055b3fee13a2aea10fe79658))
+ __\*:__ fix: set job attempt count in ColdBoxAsyncProvider and tighten tryToLockRecords guard ([925b8bb](https://github.com/coldbox-modules/cbq/commit/925b8bb81e51e52969922336c1bf298e9ab1e79e))
+ __\*:__ test: verify timeout watcher respects job-specific timeout over pool timeout ([5b477d5](https://github.com/coldbox-modules/cbq/commit/5b477d50dd8bdee44c536665f27ae4c7f9488ce6))
+ __\*:__ v6.0.0-beta.2
 ([22766cb](https://github.com/coldbox-modules/cbq/commit/22766cb73dec6e9c79e67d4f11d4132785a6f8d0))
+ __\*:__ chore: add interceptors to cfformat scripts ([3c390ac](https://github.com/coldbox-modules/cbq/commit/3c390ac58f5d27dbba1e9beab85933b44a5f03d4))
+ __\*:__ fix: use availableDate instead of reservedDate for timeout watcher ([c302ee0](https://github.com/coldbox-modules/cbq/commit/c302ee08cea608cc130d98473b2d11cf82343813))
+ __\*:__ fix: handle complex stackTrace objects in LogFailedJobsInterceptor ([e665fa9](https://github.com/coldbox-modules/cbq/commit/e665fa9102bdf1236d299fab8ec9e571e51d467b))
+ __\*:__ v6.0.0-beta.1
 ([cef8a75](https://github.com/coldbox-modules/cbq/commit/cef8a75851c85391cb2689af2cb90ca4be9e6732))
+ __\*:__ Do not change `failedJobIds` except for incrementing failed jobs
 ([ac8eaf0](https://github.com/coldbox-modules/cbq/commit/ac8eaf00bf0b7a260a13acf5e5a7bc90c1de6e4b))
+ __\*:__ Apply cfformat changes
 ([333b7c9](https://github.com/coldbox-modules/cbq/commit/333b7c9c48351064648a69803058925ae00c9863))
+ __\*:__ breaking: require successfulJobs and add batch count coverage
 ([bd3a6d4](https://github.com/coldbox-modules/cbq/commit/bd3a6d4072d2327b8b0eabcf24fd9bf1ed014b80))
+ __\*:__ test: load lib jars in test app and require time UUID generator
 ([cd5caff](https://github.com/coldbox-modules/cbq/commit/cd5caff187c75914f775638d5eee65edc8ecd16c))
+ __\*:__ fix: make batch name optional and nullable
 ([2402bbc](https://github.com/coldbox-modules/cbq/commit/2402bbc6a2bc6a7ca7a4fefa0acc5278905ec1d1))
+ __\*:__ fix: complete batches correctly when jobs end in failure
 ([278aef1](https://github.com/coldbox-modules/cbq/commit/278aef1428932324e2f16063a858f2e060987820))
+ __\*:__ test: reproduce missing batch finally dispatch on terminal failure
 ([8981547](https://github.com/coldbox-modules/cbq/commit/8981547be1c8ce14ab8feffbbf2a3958a03c9bf7))


# v5.0.7
## 16 Oct 2025 — 20:32:53 UTC

### fix

+ __AbstractQueueProvider:__ Update `release` to follow the new `push` method signature
 ([fc28483](https://github.com/coldbox-modules/cbq/commit/fc2848345445adf7c36e34eeb403d92fc46d8831))


# v5.0.6
## 16 Oct 2025 — 14:33:23 UTC

### fix

+ __AbstractQueueProvider:__ Correct void return on shutdown method ([4363f11](https://github.com/coldbox-modules/cbq/commit/4363f111c0e7d88721d3630bc0e6ac4c2d3e5692))


# v5.0.5
## 14 Oct 2025 — 20:36:54 UTC

### fix

+ __ModuleConfig:__ Make shutdown methods public
 ([df0350a](https://github.com/coldbox-modules/cbq/commit/df0350a2a45e3662ad06bea0462425e09f715a53))


# v5.0.4
## 14 Oct 2025 — 19:29:50 UTC

### fix

+ __QueueConnection:__ Add `shutdown` pass through method to the QueueProvider
 ([1192c51](https://github.com/coldbox-modules/cbq/commit/1192c510e2c99951fc15ae0679679528460f6135))


# v5.0.3
## 14 Oct 2025 — 16:37:59 UTC

### fix

+ __ModuleConfig:__ Fix shutdown on unload logic
 ([aca7ece](https://github.com/coldbox-modules/cbq/commit/aca7ece6ba7bae6a06e41220fda219183beea3c9))


# v5.0.2
## 13 Oct 2025 — 19:31:41 UTC

### fix

+ __ModuleConfig:__ Add missing `config` variable in ModuleConfig
 ([1cff751](https://github.com/coldbox-modules/cbq/commit/1cff751c7f88988304ead62b2e8a25fd2c02a18c))


# v5.0.1
## 10 Oct 2025 — 17:13:35 UTC

### fix

+ __QueueProvider:__ Add exception to the `afterJobException` and `afterJobFailed` lifecycle methods
 ([d263896](https://github.com/coldbox-modules/cbq/commit/d263896718cdcfe9a4b54c3bb13d1c62ac1102e2))


# v5.0.0
## 10 Oct 2025 — 16:37:07 UTC

### BREAKING

+ __AbstractQueueProvider:__ Pass in the full job object to `push` ([dcd077f](https://github.com/coldbox-modules/cbq/commit/dcd077fe6d822ad7ede0fa2cd32ead4371483efc))

### chore

+ __CI:__ Update CI matrix
 ([ace3afa](https://github.com/coldbox-modules/cbq/commit/ace3afa8e23ff15637f1e9fbb6a487fbaba25618))

### feat

+ __AbstractJob:__ Allow Jobs to be cancelled, preventing further retries
 ([5ece4df](https://github.com/coldbox-modules/cbq/commit/5ece4df2616f10a43b5ca5002887e6b081506504))
+ __AbstractQueueProvider:__ Add a `afterJobExpection` provider-level method
 ([1262a67](https://github.com/coldbox-modules/cbq/commit/1262a670b6e56828a9f0ae608ccf64e8d532c7c4))
+ __AbstractJob:__ Add a `providerContext` field on the job ([dae0d8e](https://github.com/coldbox-modules/cbq/commit/dae0d8efac1ab545402a54d9ecf4b473041e3035))
+ __lifecycle:__ Call `shutdown` on connections and workers on `onUnload` ([fb7d808](https://github.com/coldbox-modules/cbq/commit/fb7d808bfed9102ae7370f1d6a9b47c78950f042))

### fix

+ __ModuleConfig:__ Use `afterConfigurationLoad` to let all other modules load ([1791bb9](https://github.com/coldbox-modules/cbq/commit/1791bb99c256bcfcec36b5bdfc93aaf85300f4f2))


# v4.0.0
## 31 Jan 2025 — 17:41:44 UTC

### BREAKING

+ __Batch:__ ACF currently errors when compiling PendingBatch.cfc ([78c0c39](https://github.com/coldbox-modules/cbq/commit/78c0c39042538112e5fb2bcfe96ec873fc1d0ee5))
+ __FailedJobs:__ Use a unix timestamp as the failed job log failedDate column type ([0f36ad8](https://github.com/coldbox-modules/cbq/commit/0f36ad88caac3ce4f19cf76c498642933389ec7a))
+ __DBProvider:__ Better locking to avoid duplicate runs of the same job ([eed4c61](https://github.com/coldbox-modules/cbq/commit/eed4c6184745e53a59a1b51b66c02657e11834ef))
+ __Config:__ Worker Pools can only define a single queue to work. (#15) ([a417b09](https://github.com/coldbox-modules/cbq/commit/a417b09e66d805f33870bf4607f1262754a98a15))
+ __Config:__ Remove work method in favor of configure ([eb94b08](https://github.com/coldbox-modules/cbq/commit/eb94b0808172259b0bf94d3ae868e0d800292f41))

### chore

+ __DBProvider:__ Remove `lockForUpdate` flag and add debug logging
 ([413760f](https://github.com/coldbox-modules/cbq/commit/413760f93f3ffb5e3b5fb8609f3a309afe74d0ab))

### feat

+ __WorkerPool:__ Make shutdown timeout configurable
 ([575651c](https://github.com/coldbox-modules/cbq/commit/575651c916d8fbb94619f6468e9fdade94cf923e))
+ __DBProvider:__ Add back ability to work on multiple queues ([364b9ca](https://github.com/coldbox-modules/cbq/commit/364b9ca4b1d0d138877ed148774301985203c27b))
+ __Interceptors:__ Add ability to restrict interceptor execution with `jobPattern` ([552e8ae](https://github.com/coldbox-modules/cbq/commit/552e8ae1edc9b7ad8db575d4c15b250b1d86a5ad))
+ __Job:__ Add support for `before` and `after` lifecycle methods ([8cf8390](https://github.com/coldbox-modules/cbq/commit/8cf839098f3571dfe37f385bcb39a1c24deef115))
+ __Config:__ Add environment detection for config file ([7004069](https://github.com/coldbox-modules/cbq/commit/700406998b67a46028230f90c3459450b8acb5e6))

### fix

+ __Batch:__ Don't override Batch job queues unless one is specifically requested
 ([6926067](https://github.com/coldbox-modules/cbq/commit/6926067c3a28655a80ab967a92cfdd64e1af23c3))
+ __SyncProvider:__ Fix stack overflow when releasing a job too many times ([5997087](https://github.com/coldbox-modules/cbq/commit/599708759cbb1f90e30a2f21e3e3ab2d8a1cca1d))
+ __SyncProvider:__ Add chained jobs to the Sync job memento. ([b1af5aa](https://github.com/coldbox-modules/cbq/commit/b1af5aae205b06e3c749be26b200670f416c90e6))
+ __SyncProvider:__ Un-nest chains to prevent stack overflows
 ([b89c81a](https://github.com/coldbox-modules/cbq/commit/b89c81a5c47f6d353a0d46110eba5739bb16e4c6))
+ __FailedJobs:__ Fix variable name
 ([b6e5f40](https://github.com/coldbox-modules/cbq/commit/b6e5f40dc993db45e7efdf311fa24152a65a712c))
+ __FailedJobs:__ Inject logbox into the interceptor
 ([f759d4f](https://github.com/coldbox-modules/cbq/commit/f759d4ffa50af9a1f4f07bb9a20b15fbb0039de4))
+ __FailedJobs:__ Use CF_SQL_VARCHAR as the SQL type for `originalId`
 ([041f34b](https://github.com/coldbox-modules/cbq/commit/041f34bcdada079647c226f2bc812293b4c44564))
+ __FailedJobs:__ Make originalId able to track all provider ids
 ([ecbade0](https://github.com/coldbox-modules/cbq/commit/ecbade0102f93d27fd2096e392f0dbe9371b27fb))
+ __FailedJobs:__ Log errors logging failed jobs
 ([fd4bffa](https://github.com/coldbox-modules/cbq/commit/fd4bffab61a5046b8baf263e37666292e0cdd760))
+ __DBProvider:__ Fix releasing job timeouts using the wrong value
 ([276a473](https://github.com/coldbox-modules/cbq/commit/276a473879cb3a354fed911094aa59ad046a2b10))
+ __DBProvider:__ Allow picking up of jobs that were previously reserved but not released correctly
 ([67c3659](https://github.com/coldbox-modules/cbq/commit/67c365927f27eafc85c727b972465249912805c3))
+ __DBProvider:__ When claiming a job, the DBProvider should extend the availableDate by the job timeout, not backoff.
 ([bb0b0e2](https://github.com/coldbox-modules/cbq/commit/bb0b0e20487255ecf99c6d4abf10b3de99e4b6ee))
+ __WorkerPool:__ Correctly shutdown worker pools
 ([fcaee85](https://github.com/coldbox-modules/cbq/commit/fcaee854ba4fd7340b0d2ced25008b49c46f4165))
+ __DBProvider:__ Fix for unwrapping an Optional in a log message
 ([9025919](https://github.com/coldbox-modules/cbq/commit/90259191841ef00073bfc4dab188cc02916a8b35))
+ __DBProvider:__ Disable forceRun until we figure out why it's losing mappings
 ([4418d4c](https://github.com/coldbox-modules/cbq/commit/4418d4c67428144eb77827fb34338c46e9df5f49))
+ __SyncProvider:__ Add pool to releaseJob call
 ([0430bcd](https://github.com/coldbox-modules/cbq/commit/0430bcda975a373532fed2770cf654f209ea53ff))
+ __ColdBoxAsyncProvider:__ Respect WorkerPools in ColdBoxAsyncProvider
 ([a5011f3](https://github.com/coldbox-modules/cbq/commit/a5011f3459d13d4804848700a7c9ca89afab21e7))
+ __ColdBoxAsyncProvider:__ Fix unbound thread CPU usage in ColdBoxAsyncProvider ([54ae0bf](https://github.com/coldbox-modules/cbq/commit/54ae0bfefaaa968c7b1588773acdbe0cd5fdc98d))
+ __box.json:__ Upgrade to qb v9 ([08b9e2e](https://github.com/coldbox-modules/cbq/commit/08b9e2e69131e4b0ac9e50b9b9902f723c64a2fd))
+ __DBProvider:__ Fix duplicate job runs ([5736613](https://github.com/coldbox-modules/cbq/commit/5736613863219c1986fa52de8a0cff647f00df3a))
+ __DBProvider:__ Missing Parameter to releaseJob ([6b079d8](https://github.com/coldbox-modules/cbq/commit/6b079d8fb1d2cb052676916931708090aecd1a6a))
+ __SyncProvider:__ Pass the pool to getMaxAttemptsForJob ([d5d6742](https://github.com/coldbox-modules/cbq/commit/d5d6742cfbf37639e31387ddd1895c8a600a917e))
+ __Scheduler:__ Fix onAnyTaskError exception logging
 ([43e56c2](https://github.com/coldbox-modules/cbq/commit/43e56c2050ca31d69d5c393570f3c84cc864b203))

### other

+ __\*:__ ci: Adds Coldbox 7 Tests and Experimental Matrix (#18) ([1eb27a3](https://github.com/coldbox-modules/cbq/commit/1eb27a3145f02d7a8877845c4d089b5a9032b373))
+ __\*:__ fix: Replace typo excpetion with exception ([56cdd07](https://github.com/coldbox-modules/cbq/commit/56cdd07d12d59080f554e818a35ecae422ec2f26))
+ __\*:__ fix: Update syntax for Lucee 6.1 and ACF ([a4f4502](https://github.com/coldbox-modules/cbq/commit/a4f4502e443a14cad93d13259a96f4a52681a865))
+ __\*:__ Fix missing shutdownTimeout variable
 ([9bb553c](https://github.com/coldbox-modules/cbq/commit/9bb553c8b7ce7e0d1217e0578469928363557dab))
+ __\*:__ feat: Add clean-up tasks for completed or failed jobs, failed job logs, and completed or cancelled batches.
 ([80ee9e9](https://github.com/coldbox-modules/cbq/commit/80ee9e9afc271df06e86fe86fd19dffb3b5e9bb6))
+ __\*:__ v3.0.0-beta.1
 ([139302b](https://github.com/coldbox-modules/cbq/commit/139302b807ae44b124219adbb64a974797d120dc))
+ __\*:__ fix: reload module mappings in an attempt to work around ColdBox Async losing them
 ([152e282](https://github.com/coldbox-modules/cbq/commit/152e28275a04cdd6d01be380d05759c11af8b368))
+ __\*:__ fix: Fix moduleSettings missing a queryOptions key for failed jobs
 ([f47402d](https://github.com/coldbox-modules/cbq/commit/f47402dc5d93bbaf54e14ecb28a9e1ed03406be7))
+ __\*:__ v1.0.0 ([d4196ed](https://github.com/coldbox-modules/cbq/commit/d4196edcc9120ad90a80129a0f969ef07a0b2221))
+ __\*:__ fix: Adjust moduleSettings to be more internally consistent.
 ([1898ebd](https://github.com/coldbox-modules/cbq/commit/1898ebd4d0241b958c49e55e1ce01569d7300510))
+ __\*:__ chore: code cleanup
 ([3e4baae](https://github.com/coldbox-modules/cbq/commit/3e4baae7c98e6e4f20b85c48d8c2b87203be8b28))
+ __\*:__ fix: Update ColdBoxAsyncProvider for named worker pools
 ([bb169c3](https://github.com/coldbox-modules/cbq/commit/bb169c3d4743b9218c2068f145cd02c7d3b3429d))
+ __\*:__ feat: Add failed jobs table and interceptor
 ([edc7952](https://github.com/coldbox-modules/cbq/commit/edc795227fa8006e58f9ad95d5d8e0a0c9c8a3e4))
+ __\*:__ fix: Ensure batch jobs are recorded from SyncProvider
 ([c3161f8](https://github.com/coldbox-modules/cbq/commit/c3161f862eda5d00f408b0fa47a110fdbc2668be))
+ __\*:__ feat: Allow setting connections on Batches
 ([a612729](https://github.com/coldbox-modules/cbq/commit/a612729e1b7d59c5331a38ece226bc8073021f4a))
+ __\*:__ feat: Allow for infinite attempts when setting maxAttempts to 0
 ([3467e26](https://github.com/coldbox-modules/cbq/commit/3467e261be864dfe5f1f20f6ae124c9d5d946467))
+ __\*:__ tests: Temporarily only test on Lucee 5
 ([84b200f](https://github.com/coldbox-modules/cbq/commit/84b200f361ced5ceafa827f07a390844f724be73))
+ __\*:__ tests: ACF-specific fixes
 ([7328566](https://github.com/coldbox-modules/cbq/commit/73285668fdcf90c07c23c663adcbc95a4194807b))
+ __\*:__ tests: Fix for ACF and MockBox
 ([d85e869](https://github.com/coldbox-modules/cbq/commit/d85e869b734a50d4cc57a9c9203b0c3946852337))
+ __\*:__ tests: Install cfconfig in pipelines
 ([e3b58dd](https://github.com/coldbox-modules/cbq/commit/e3b58dd4ba4eebc99574a7a620438b93a3d35400))
+ __\*:__ tests: Add CFMigrations dependency
 ([d49d906](https://github.com/coldbox-modules/cbq/commit/d49d90689c4017659372380ce538c92ed1241151))
+ __\*:__ tests: Add database for DBProvider tests
 ([0cee608](https://github.com/coldbox-modules/cbq/commit/0cee60879965e751ff959d0974fe79267889e3a3))
+ __\*:__ docs: Add docblocks to PendingBatch
 ([20ecb08](https://github.com/coldbox-modules/cbq/commit/20ecb08e4849324c9c232881fd179cf4815c6b8f))
+ __\*:__ feat: Manually `release` a job inside the `handle` method. ([451b616](https://github.com/coldbox-modules/cbq/commit/451b6169cd3c25feb6a27913cb7a225b1eed6a01))
+ __\*:__ feat: BatchableJob is no longer needed; it all goes through AbstractJob
 ([751e138](https://github.com/coldbox-modules/cbq/commit/751e1380a8038c3093c52f09174be2913bef5df5))
+ __\*:__ fix: Avoid calling getMemento() on null jobs in PendingBatch ([01d8591](https://github.com/coldbox-modules/cbq/commit/01d85912f95fc236cf082f5074136b670ca37e77))
+ __\*:__ chore: Update README newWorkerPool function ([077772d](https://github.com/coldbox-modules/cbq/commit/077772d4e84a2ef5e81f3cb8818167887d22df36))
+ __\*:__ fix: incorrect throw that causing raw HTML as the exception message ([c8ae745](https://github.com/coldbox-modules/cbq/commit/c8ae74532ddf5632db559eb65251250cfb44894f))
+ __\*:__ feat: Provide cbq helper to jobs by default
 ([dd0d5eb](https://github.com/coldbox-modules/cbq/commit/dd0d5eb5445d92fe99c094c070a9c4f5282e5bc8))
+ __\*:__ fix: Add missing queryOptions to qb calls
 ([767c4f7](https://github.com/coldbox-modules/cbq/commit/767c4f748907a942e666668df67e2cd2fa650b3d))
+ __\*:__ feat: if a job defines an `onFailure` method, call it when the job fails
 ([6b091f7](https://github.com/coldbox-modules/cbq/commit/6b091f7ab0955218234b7ef989532716a737102b))
+ __\*:__ fix: Allow for setting different datasources for Batches
 ([4f54b79](https://github.com/coldbox-modules/cbq/commit/4f54b79263defcec0ec5f07c527da4a224035714))
+ __\*:__ feat: Use module defaults for worker pool settings
 ([81b3484](https://github.com/coldbox-modules/cbq/commit/81b3484016e360a100b25dd7cbb081bd96782692))
+ __\*:__ chore: Clean up LogBox logs for better error grouping in StacheBox
 ([ca4f738](https://github.com/coldbox-modules/cbq/commit/ca4f738973fec7d367a228d199544f7086509e89))
+ __\*:__ feat: Docblocks, listen block for Sync Provider, remove onQueue from QueueConnectionDefinition
 ([750a166](https://github.com/coldbox-modules/cbq/commit/750a1667e908cdd4775d8d2170b11c73d73441dd))
+ __\*:__ feat: Enable multiple worker pools per connection and queue priority order
 ([56f0456](https://github.com/coldbox-modules/cbq/commit/56f04564bfdd37576708d418478075153993a686))
+ __\*:__ fix: Fix issues where config properties were not correctly applied
 ([ab78ce6](https://github.com/coldbox-modules/cbq/commit/ab78ce62b2f1c6c882a522a78b5c4477a3789c01))
+ __\*:__ fix: use `cbq.job` in case the job is not defined on this server
 ([14a6dfd](https://github.com/coldbox-modules/cbq/commit/14a6dfd82b3957ce83d66b2a5f3ac43485d5b2bc))
+ __\*:__ fix: Use job queue if present in chained jobs ([a78dbbb](https://github.com/coldbox-modules/cbq/commit/a78dbbb0203f4cad073129745518d0cf77e1b20c))
+ __\*:__ fix: Allow for chains longer than 2
 ([aeb9229](https://github.com/coldbox-modules/cbq/commit/aeb9229e25ad078c6bd4b22d56c2a6fd5578fd03))
+ __\*:__ feat: Add connection and queue to mementos
 ([a45ae5a](https://github.com/coldbox-modules/cbq/commit/a45ae5ae7cf93abc1f9bf32b03678e6602d075d6))
+ __\*:__ feat: Add support for batched jobs
 ([4f80090](https://github.com/coldbox-modules/cbq/commit/4f80090b390bac84d2d815d6736aa0031a09f6b2))
+ __\*:__ docs: fix typo ([61d09a1](https://github.com/coldbox-modules/cbq/commit/61d09a1d679e0dd344812214a28dce6e4b81cde4))
+ __\*:__ docs: Fixed onQueue argument name in README ([4b0d24c](https://github.com/coldbox-modules/cbq/commit/4b0d24cac6c2485e05a6f2dce973c0d0d1f6829b))
+ __\*:__ Merge pull request #1 from Daemach/main ([cab3958](https://github.com/coldbox-modules/cbq/commit/cab3958525ade2219490cf5687b5cf4591f87b52))
+ __\*:__ Typo fix
 ([c59afd8](https://github.com/coldbox-modules/cbq/commit/c59afd8ee7445d60f0ea0d16f2b0972d96f73dba))
+ __\*:__ fix: Temporarily disable scale spec ([1e40d8e](https://github.com/coldbox-modules/cbq/commit/1e40d8e84166e8cc396393c036f4dffba6c1a591))
+ __\*:__ 0.1.4 ([af7bfe9](https://github.com/coldbox-modules/cbq/commit/af7bfe9413282f9aa3bdb0493198c48df43c37c4))
+ __\*:__ fix: Don't do timeout or backoff in SyncProvider
 ([a0a5e21](https://github.com/coldbox-modules/cbq/commit/a0a5e216fbf3ddc309efe3535799bbd52bb72bf0))
+ __\*:__ 0.1.3 ([ccd684b](https://github.com/coldbox-modules/cbq/commit/ccd684b69762779bb60f3f4c8f2bc33a5e61fe00))
+ __\*:__ fix: Standardize on seconds for timeout and backoff
 ([39d1107](https://github.com/coldbox-modules/cbq/commit/39d1107dd3b84f3f457d1a8f8a4f01ba92f32e81))
+ __\*:__ 0.1.2 ([7037c29](https://github.com/coldbox-modules/cbq/commit/7037c299753f9cafc021b7aea22398c065fd3e61))
+ __\*:__ v0.1.1
 ([6cb9053](https://github.com/coldbox-modules/cbq/commit/6cb90536df5490521ed576452fa33227140d0095))
+ __\*:__ feat: Add chained jobs and job helpers in cbq model
 ([350047c](https://github.com/coldbox-modules/cbq/commit/350047cdd5627ae3bccd6188ddaa9b9c52b1b13a))
+ __\*:__ v0.1.0
 ([65ebb72](https://github.com/coldbox-modules/cbq/commit/65ebb72b87cbcc9737bdfaa46b8d23d426e4dfdc))
+ __\*:__ Initial commit
 ([d601988](https://github.com/coldbox-modules/cbq/commit/d601988acaae92f063ae9d8074fcbed3decbedc6))

### perf

+ __DBProvider:__ Increase throughput for DBProvider ([6fb8fd3](https://github.com/coldbox-modules/cbq/commit/6fb8fd3e098589d9d9135d56c1f6058fee99782b))


# v3.0.13
## 20 Sep 2024 — 15:39:44 UTC

### other

+ __\*:__ fix: Replace typo excpetion with exception ([56cdd07](https://github.com/coldbox-modules/cbq/commit/56cdd07d12d59080f554e818a35ecae422ec2f26))


# v3.0.12
## 03 Sep 2024 — 15:53:21 UTC

### other

+ __\*:__ fix: Update syntax for Lucee 6.1 and ACF ([a4f4502](https://github.com/coldbox-modules/cbq/commit/a4f4502e443a14cad93d13259a96f4a52681a865))


# v3.0.11
## 07 Aug 2024 — 18:40:35 UTC

### other

+ __\*:__ Fix missing shutdownTimeout variable
 ([9bb553c](https://github.com/coldbox-modules/cbq/commit/9bb553c8b7ce7e0d1217e0578469928363557dab))


# v3.0.10
## 07 Aug 2024 — 16:37:29 UTC

### fix

+ __Batch:__ Don't override Batch job queues unless one is specifically requested
 ([6926067](https://github.com/coldbox-modules/cbq/commit/6926067c3a28655a80ab967a92cfdd64e1af23c3))


# v3.0.9
## 25 Jun 2024 — 16:46:56 UTC

### fix

+ __SyncProvider:__ Fix stack overflow when releasing a job too many times ([5997087](https://github.com/coldbox-modules/cbq/commit/599708759cbb1f90e30a2f21e3e3ab2d8a1cca1d))


# v3.0.8
## 12 Jun 2024 — 17:21:18 UTC

### fix

+ __SyncProvider:__ Add chained jobs to the Sync job memento. ([b1af5aa](https://github.com/coldbox-modules/cbq/commit/b1af5aae205b06e3c749be26b200670f416c90e6))


# v3.0.7
## 23 May 2024 — 21:34:49 UTC

### fix

+ __SyncProvider:__ Un-nest chains to prevent stack overflows
 ([b89c81a](https://github.com/coldbox-modules/cbq/commit/b89c81a5c47f6d353a0d46110eba5739bb16e4c6))


# v3.0.6
## 23 May 2024 — 17:07:59 UTC

### fix

+ __FailedJobs:__ Fix variable name
 ([b6e5f40](https://github.com/coldbox-modules/cbq/commit/b6e5f40dc993db45e7efdf311fa24152a65a712c))


# v3.0.5
## 23 May 2024 — 17:03:25 UTC

### fix

+ __FailedJobs:__ Inject logbox into the interceptor
 ([f759d4f](https://github.com/coldbox-modules/cbq/commit/f759d4ffa50af9a1f4f07bb9a20b15fbb0039de4))


# v3.0.4
## 23 May 2024 — 16:58:00 UTC

### fix

+ __FailedJobs:__ Use CF_SQL_VARCHAR as the SQL type for `originalId`
 ([041f34b](https://github.com/coldbox-modules/cbq/commit/041f34bcdada079647c226f2bc812293b4c44564))


# v3.0.3
## 23 May 2024 — 16:40:10 UTC

### fix

+ __FailedJobs:__ Make originalId able to track all provider ids
 ([ecbade0](https://github.com/coldbox-modules/cbq/commit/ecbade0102f93d27fd2096e392f0dbe9371b27fb))


# v3.0.2
## 21 May 2024 — 14:01:55 UTC

### fix

+ __FailedJobs:__ Log errors logging failed jobs
 ([fd4bffa](https://github.com/coldbox-modules/cbq/commit/fd4bffab61a5046b8baf263e37666292e0cdd760))


# v3.0.1
## 16 May 2024 — 15:48:35 UTC

### fix

+ __DBProvider:__ Fix releasing job timeouts using the wrong value
 ([276a473](https://github.com/coldbox-modules/cbq/commit/276a473879cb3a354fed911094aa59ad046a2b10))


# v3.0.0
## 16 May 2024 — 14:58:33 UTC

### BREAKING

+ __FailedJobs:__ Use a unix timestamp as the failed job log failedDate column type ([0f36ad8](https://github.com/coldbox-modules/cbq/commit/0f36ad88caac3ce4f19cf76c498642933389ec7a))
+ __DBProvider:__ Better locking to avoid duplicate runs of the same job ([eed4c61](https://github.com/coldbox-modules/cbq/commit/eed4c6184745e53a59a1b51b66c02657e11834ef))

### chore

+ __DBProvider:__ Remove `lockForUpdate` flag and add debug logging
 ([413760f](https://github.com/coldbox-modules/cbq/commit/413760f93f3ffb5e3b5fb8609f3a309afe74d0ab))

### feat

+ __WorkerPool:__ Make shutdown timeout configurable
 ([575651c](https://github.com/coldbox-modules/cbq/commit/575651c916d8fbb94619f6468e9fdade94cf923e))

### fix

+ __DBProvider:__ Allow picking up of jobs that were previously reserved but not released correctly
 ([67c3659](https://github.com/coldbox-modules/cbq/commit/67c365927f27eafc85c727b972465249912805c3))
+ __DBProvider:__ When claiming a job, the DBProvider should extend the availableDate by the job timeout, not backoff.
 ([bb0b0e2](https://github.com/coldbox-modules/cbq/commit/bb0b0e20487255ecf99c6d4abf10b3de99e4b6ee))
+ __WorkerPool:__ Correctly shutdown worker pools
 ([fcaee85](https://github.com/coldbox-modules/cbq/commit/fcaee854ba4fd7340b0d2ced25008b49c46f4165))
+ __DBProvider:__ Fix for unwrapping an Optional in a log message
 ([9025919](https://github.com/coldbox-modules/cbq/commit/90259191841ef00073bfc4dab188cc02916a8b35))

### other

+ __\*:__ feat: Add clean-up tasks for completed or failed jobs, failed job logs, and completed or cancelled batches.
 ([80ee9e9](https://github.com/coldbox-modules/cbq/commit/80ee9e9afc271df06e86fe86fd19dffb3b5e9bb6))
+ __\*:__ v3.0.0-beta.1
 ([139302b](https://github.com/coldbox-modules/cbq/commit/139302b807ae44b124219adbb64a974797d120dc))


# v2.1.0
## 13 Feb 2024 — 23:42:12 UTC

### feat

+ __DBProvider:__ Add back ability to work on multiple queues ([364b9ca](https://github.com/coldbox-modules/cbq/commit/364b9ca4b1d0d138877ed148774301985203c27b))
+ __Interceptors:__ Add ability to restrict interceptor execution with `jobPattern` ([552e8ae](https://github.com/coldbox-modules/cbq/commit/552e8ae1edc9b7ad8db575d4c15b250b1d86a5ad))
+ __Job:__ Add support for `before` and `after` lifecycle methods ([8cf8390](https://github.com/coldbox-modules/cbq/commit/8cf839098f3571dfe37f385bcb39a1c24deef115))


# v2.0.5
## 09 Nov 2023 — 16:58:45 UTC

### fix

+ __DBProvider:__ Disable forceRun until we figure out why it's losing mappings
 ([4418d4c](https://github.com/coldbox-modules/cbq/commit/4418d4c67428144eb77827fb34338c46e9df5f49))


# v2.0.4
## 06 Nov 2023 — 19:33:46 UTC

### other

+ __\*:__ fix: reload module mappings in an attempt to work around ColdBox Async losing them
 ([152e282](https://github.com/coldbox-modules/cbq/commit/152e28275a04cdd6d01be380d05759c11af8b368))


