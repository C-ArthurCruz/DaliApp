; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [193 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [386 x i64] [
	i64 98382396393917666, ; 0: Microsoft.Extensions.Primitives.dll => 0x15d8644ad360ce2 => 69
	i64 120698629574877762, ; 1: Mono.Android => 0x1accec39cafe242 => 192
	i64 131669012237370309, ; 2: Microsoft.Maui.Essentials.dll => 0x1d3c844de55c3c5 => 76
	i64 160518225272466977, ; 3: Microsoft.Extensions.Hosting.Abstractions => 0x23a4679b5576e21 => 64
	i64 195258733703605363, ; 4: System.Net.Http.Formatting => 0x2b5b2c8a5b22c73 => 40
	i64 196720943101637631, ; 5: System.Linq.Expressions.dll => 0x2bae4a7cd73f3ff => 143
	i64 210515253464952879, ; 6: Xamarin.AndroidX.Collection.dll => 0x2ebe681f694702f => 93
	i64 232391251801502327, ; 7: Xamarin.AndroidX.SavedState.dll => 0x3399e9cbc897277 => 110
	i64 535107122908063503, ; 8: Microsoft.Extensions.ObjectPool.dll => 0x76d1517d9b7670f => 67
	i64 560278790331054453, ; 9: System.Reflection.Primitives => 0x7c6829760de3975 => 157
	i64 750875890346172408, ; 10: System.Threading.Thread => 0xa6ba5a4da7d1ff8 => 180
	i64 799765834175365804, ; 11: System.ComponentModel.dll => 0xb1956c9f18442ac => 128
	i64 805302231655005164, ; 12: hu\Microsoft.Maui.Controls.resources.dll => 0xb2d021ceea03bec => 12
	i64 872800313462103108, ; 13: Xamarin.AndroidX.DrawerLayout => 0xc1ccf42c3c21c44 => 98
	i64 1001381392624924420, ; 14: Microsoft.AspNetCore.Authentication.Core.dll => 0xde59f1230183704 => 43
	i64 1010599046655515943, ; 15: System.Reflection.Primitives.dll => 0xe065e7a82401d27 => 157
	i64 1120440138749646132, ; 16: Xamarin.Google.Android.Material.dll => 0xf8c9a5eae431534 => 114
	i64 1316090671917911416, ; 17: DaliApp => 0x1243b17e3fdf4d78 => 117
	i64 1326794923564391531, ; 18: Microsoft.AspNetCore.Authentication => 0x1269b8f40cd8dc6b => 41
	i64 1369545283391376210, ; 19: Xamarin.AndroidX.Navigation.Fragment.dll => 0x13019a2dd85acb52 => 106
	i64 1476839205573959279, ; 20: System.Net.Primitives.dll => 0x147ec96ece9b1e6f => 147
	i64 1486715745332614827, ; 21: Microsoft.Maui.Controls.dll => 0x14a1e017ea87d6ab => 73
	i64 1513467482682125403, ; 22: Mono.Android.Runtime => 0x1500eaa8245f6c5b => 191
	i64 1537168428375924959, ; 23: System.Threading.Thread.dll => 0x15551e8a954ae0df => 180
	i64 1624659445732251991, ; 24: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0x168bf32877da9957 => 91
	i64 1628611045998245443, ; 25: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0x1699fd1e1a00b643 => 103
	i64 1639340239664632727, ; 26: Microsoft.AspNetCore.Cryptography.Internal.dll => 0x16c01b432b36d397 => 45
	i64 1731380447121279447, ; 27: Newtonsoft.Json => 0x18071957e9b889d7 => 80
	i64 1743969030606105336, ; 28: System.Memory.dll => 0x1833d297e88f2af8 => 145
	i64 1767386781656293639, ; 29: System.Private.Uri.dll => 0x188704e9f5582107 => 153
	i64 1795316252682057001, ; 30: Xamarin.AndroidX.AppCompat.dll => 0x18ea3e9eac997529 => 90
	i64 1835311033149317475, ; 31: es\Microsoft.Maui.Controls.resources => 0x197855a927386163 => 6
	i64 1836611346387731153, ; 32: Xamarin.AndroidX.SavedState => 0x197cf449ebe482d1 => 110
	i64 1881198190668717030, ; 33: tr\Microsoft.Maui.Controls.resources => 0x1a1b5bc992ea9be6 => 28
	i64 1920760634179481754, ; 34: Microsoft.Maui.Controls.Xaml => 0x1aa7e99ec2d2709a => 74
	i64 1972385128188460614, ; 35: System.Security.Cryptography.Algorithms => 0x1b5f51d2edefbe46 => 168
	i64 1981742497975770890, ; 36: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x1b80904d5c241f0a => 102
	i64 2133195048986300728, ; 37: Newtonsoft.Json.dll => 0x1d9aa1984b735138 => 80
	i64 2262844636196693701, ; 38: Xamarin.AndroidX.DrawerLayout.dll => 0x1f673d352266e6c5 => 98
	i64 2287834202362508563, ; 39: System.Collections.Concurrent => 0x1fc00515e8ce7513 => 121
	i64 2315304989185124968, ; 40: System.IO.FileSystem.dll => 0x20219d9ee311aa68 => 141
	i64 2329709569556905518, ; 41: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x2054ca829b447e2e => 101
	i64 2335503487726329082, ; 42: System.Text.Encodings.Web => 0x2069600c4d9d1cfa => 177
	i64 2470498323731680442, ; 43: Xamarin.AndroidX.CoordinatorLayout => 0x2248f922dc398cba => 94
	i64 2497223385847772520, ; 44: System.Runtime => 0x22a7eb7046413568 => 166
	i64 2547086958574651984, ; 45: Xamarin.AndroidX.Activity.dll => 0x2359121801df4a50 => 89
	i64 2602673633151553063, ; 46: th\Microsoft.Maui.Controls.resources => 0x241e8de13a460e27 => 27
	i64 2612152650457191105, ; 47: Microsoft.IdentityModel.Tokens.dll => 0x24403afeed9892c1 => 72
	i64 2624866290265602282, ; 48: mscorlib.dll => 0x246d65fbde2db8ea => 187
	i64 2656907746661064104, ; 49: Microsoft.Extensions.DependencyInjection => 0x24df3b84c8b75da8 => 61
	i64 2662981627730767622, ; 50: cs\Microsoft.Maui.Controls.resources => 0x24f4cfae6c48af06 => 2
	i64 2706075432581334785, ; 51: System.Net.WebSockets => 0x258de944be6c0701 => 149
	i64 2895129759130297543, ; 52: fi\Microsoft.Maui.Controls.resources => 0x282d912d479fa4c7 => 7
	i64 3017704767998173186, ; 53: Xamarin.Google.Android.Material => 0x29e10a7f7d88a002 => 114
	i64 3168817962471953758, ; 54: Microsoft.Extensions.Hosting.Abstractions.dll => 0x2bf9e725d304955e => 64
	i64 3266690593535380875, ; 55: Microsoft.AspNetCore.Authorization => 0x2d559dc982c94d8b => 44
	i64 3281594302220646930, ; 56: System.Security.Principal => 0x2d8a90a198ceba12 => 174
	i64 3289520064315143713, ; 57: Xamarin.AndroidX.Lifecycle.Common => 0x2da6b911e3063621 => 100
	i64 3311221304742556517, ; 58: System.Numerics.Vectors.dll => 0x2df3d23ba9e2b365 => 150
	i64 3325875462027654285, ; 59: System.Runtime.Numerics => 0x2e27e21c8958b48d => 163
	i64 3344514922410554693, ; 60: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x2e6a1a9a18463545 => 116
	i64 3396143930648122816, ; 61: Microsoft.Extensions.FileProviders.Abstractions => 0x2f2186e9506155c0 => 63
	i64 3402534845034375023, ; 62: System.IdentityModel.Tokens.Jwt.dll => 0x2f383b6a0629a76f => 87
	i64 3429672777697402584, ; 63: Microsoft.Maui.Essentials => 0x2f98a5385a7b1ed8 => 76
	i64 3494946837667399002, ; 64: Microsoft.Extensions.Configuration => 0x30808ba1c00a455a => 59
	i64 3522470458906976663, ; 65: Xamarin.AndroidX.SwipeRefreshLayout => 0x30e2543832f52197 => 111
	i64 3523004241079211829, ; 66: Microsoft.Extensions.Caching.Memory.dll => 0x30e439b10bb89735 => 58
	i64 3551103847008531295, ; 67: System.Private.CoreLib.dll => 0x31480e226177735f => 189
	i64 3567343442040498961, ; 68: pt\Microsoft.Maui.Controls.resources => 0x3181bff5bea4ab11 => 22
	i64 3571415421602489686, ; 69: System.Runtime.dll => 0x319037675df7e556 => 166
	i64 3634544395678783861, ; 70: System.ServiceModel => 0x32707edf08d21975 => 79
	i64 3638003163729360188, ; 71: Microsoft.Extensions.Configuration.Abstractions => 0x327cc89a39d5f53c => 60
	i64 3647754201059316852, ; 72: System.Xml.ReaderWriter => 0x329f6d1e86145474 => 183
	i64 3655542548057982301, ; 73: Microsoft.Extensions.Configuration.dll => 0x32bb18945e52855d => 59
	i64 3716579019761409177, ; 74: netstandard.dll => 0x3393f0ed5c8c5c99 => 188
	i64 3727469159507183293, ; 75: Xamarin.AndroidX.RecyclerView => 0x33baa1739ba646bd => 109
	i64 3869221888984012293, ; 76: Microsoft.Extensions.Logging.dll => 0x35b23cceda0ed605 => 65
	i64 3869649043256705283, ; 77: System.Diagnostics.Tools => 0x35b3c14d74bf0103 => 132
	i64 3890352374528606784, ; 78: Microsoft.Maui.Controls.Xaml.dll => 0x35fd4edf66e00240 => 74
	i64 3933965368022646939, ; 79: System.Net.Requests => 0x369840a8bfadc09b => 148
	i64 3966267475168208030, ; 80: System.Memory => 0x370b03412596249e => 145
	i64 4005135229510678782, ; 81: Microsoft.AspNetCore.DataProtection.Abstractions => 0x379519456862f8fe => 47
	i64 4006972109285359177, ; 82: System.Xml.XmlDocument => 0x379b9fe74ed9fe49 => 185
	i64 4009997192427317104, ; 83: System.Runtime.Serialization.Primitives => 0x37a65f335cf1a770 => 165
	i64 4070326265757318011, ; 84: da\Microsoft.Maui.Controls.resources.dll => 0x387cb42c56683b7b => 3
	i64 4073500526318903918, ; 85: System.Private.Xml.dll => 0x3887fb25779ae26e => 155
	i64 4120493066591692148, ; 86: zh-Hant\Microsoft.Maui.Controls.resources => 0x392eee9cdda86574 => 33
	i64 4154383907710350974, ; 87: System.ComponentModel => 0x39a7562737acb67e => 128
	i64 4168469861834746866, ; 88: System.Security.Claims.dll => 0x39d96140fb94ebf2 => 167
	i64 4187479170553454871, ; 89: System.Linq.Expressions => 0x3a1cea1e912fa117 => 143
	i64 4202567570116092282, ; 90: Newtonsoft.Json.Bson => 0x3a5284f05958a17a => 81
	i64 4205801962323029395, ; 91: System.ComponentModel.TypeConverter => 0x3a5e0299f7e7ad93 => 127
	i64 4225924121207573736, ; 92: Microsoft.AspNetCore.Authentication.Abstractions => 0x3aa57f992c550ce8 => 42
	i64 4243591448627561453, ; 93: Microsoft.AspNetCore.Http.Extensions.dll => 0x3ae443f06354c3ed => 52
	i64 4250192876909962317, ; 94: Microsoft.AspNetCore.Hosting.Abstractions => 0x3afbb7e72f1d244d => 48
	i64 4360412976914417659, ; 95: tr\Microsoft.Maui.Controls.resources.dll => 0x3c834c8002fcc7fb => 28
	i64 4794310189461587505, ; 96: Xamarin.AndroidX.Activity => 0x4288cfb749e4c631 => 89
	i64 4795410492532947900, ; 97: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0x428cb86f8f9b7bbc => 111
	i64 4853321196694829351, ; 98: System.Runtime.Loader.dll => 0x435a75ea15de7927 => 162
	i64 4871824391508510238, ; 99: nb\Microsoft.Maui.Controls.resources.dll => 0x439c3278d7f2c61e => 18
	i64 4953714692329509532, ; 100: sv\Microsoft.Maui.Controls.resources.dll => 0x44bf21444aef129c => 26
	i64 5081566143765835342, ; 101: System.Resources.ResourceManager.dll => 0x4685597c05d06e4e => 159
	i64 5099468265966638712, ; 102: System.Resources.ResourceManager => 0x46c4f35ea8519678 => 159
	i64 5103417709280584325, ; 103: System.Collections.Specialized => 0x46d2fb5e161b6285 => 123
	i64 5106322746114322454, ; 104: Microsoft.AspNetCore.Authentication.dll => 0x46dd4d7baea43016 => 41
	i64 5112836352847824253, ; 105: Microsoft.AspNetCore.WebUtilities.dll => 0x46f47192ee32c57d => 56
	i64 5177565741364132164, ; 106: Microsoft.AspNetCore.Http => 0x47da689c1f3db944 => 50
	i64 5182934613077526976, ; 107: System.Collections.Specialized.dll => 0x47ed7b91fa9009c0 => 123
	i64 5262971552273843408, ; 108: System.Security.Principal.dll => 0x4909d4be0c44c4d0 => 174
	i64 5290786973231294105, ; 109: System.Runtime.Loader => 0x496ca6b869b72699 => 162
	i64 5334137958787756892, ; 110: System.Reactive.Linq.dll => 0x4a06aa364878b35c => 85
	i64 5446034149219586269, ; 111: System.Diagnostics.Debug => 0x4b94333452e150dd => 130
	i64 5471532531798518949, ; 112: sv\Microsoft.Maui.Controls.resources => 0x4beec9d926d82ca5 => 26
	i64 5522859530602327440, ; 113: uk\Microsoft.Maui.Controls.resources => 0x4ca5237b51eead90 => 29
	i64 5527431512186326818, ; 114: System.IO.FileSystem.Primitives.dll => 0x4cb561acbc2a8f22 => 140
	i64 5570799893513421663, ; 115: System.IO.Compression.Brotli => 0x4d4f74fcdfa6c35f => 138
	i64 5573260873512690141, ; 116: System.Security.Cryptography.dll => 0x4d58333c6e4ea1dd => 172
	i64 5610815111739789596, ; 117: Microsoft.AspNetCore.Authentication.Core => 0x4ddd9e9de3a4d11c => 43
	i64 5650097808083101034, ; 118: System.Security.Cryptography.Algorithms.dll => 0x4e692e055d01a56a => 168
	i64 5692067934154308417, ; 119: Xamarin.AndroidX.ViewPager2.dll => 0x4efe49a0d4a8bb41 => 113
	i64 5979151488806146654, ; 120: System.Formats.Asn1 => 0x52fa3699a489d25e => 136
	i64 5984759512290286505, ; 121: System.Security.Cryptography.Primitives => 0x530e23115c33dba9 => 170
	i64 6200764641006662125, ; 122: ro\Microsoft.Maui.Controls.resources => 0x560d8a96830131ed => 23
	i64 6218967553231149354, ; 123: Firebase.Auth.dll => 0x564e360a4805d92a => 35
	i64 6278736998281604212, ; 124: System.Private.DataContractSerialization => 0x57228e08a4ad6c74 => 152
	i64 6300676701234028427, ; 125: es\Microsoft.Maui.Controls.resources.dll => 0x57708013cda25f8b => 6
	i64 6357457916754632952, ; 126: _Microsoft.Android.Resource.Designer => 0x583a3a4ac2a7a0f8 => 34
	i64 6401687960814735282, ; 127: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0x58d75d486341cfb2 => 101
	i64 6471714727257221498, ; 128: fi\Microsoft.Maui.Controls.resources.dll => 0x59d026417dd4a97a => 7
	i64 6478287442656530074, ; 129: hr\Microsoft.Maui.Controls.resources => 0x59e7801b0c6a8e9a => 11
	i64 6548213210057960872, ; 130: Xamarin.AndroidX.CustomView.dll => 0x5adfed387b066da8 => 97
	i64 6560151584539558821, ; 131: Microsoft.Extensions.Options => 0x5b0a571be53243a5 => 68
	i64 6710414900318471453, ; 132: System.Reactive.Interfaces.dll => 0x5d202ecc6cf8851d => 84
	i64 6743165466166707109, ; 133: nl\Microsoft.Maui.Controls.resources => 0x5d948943c08c43a5 => 19
	i64 6786606130239981554, ; 134: System.Diagnostics.TraceSource => 0x5e2ede51877147f2 => 133
	i64 6814185388980153342, ; 135: System.Xml.XDocument.dll => 0x5e90d98217d1abfe => 184
	i64 6876862101832370452, ; 136: System.Xml.Linq => 0x5f6f85a57d108914 => 182
	i64 6894844156784520562, ; 137: System.Numerics.Vectors => 0x5faf683aead1ad72 => 150
	i64 6911788284027924527, ; 138: Microsoft.AspNetCore.Hosting.Server.Abstractions => 0x5feb9ad2f830f02f => 49
	i64 7046697327704092548, ; 139: System.Reactive.Interfaces => 0x61cae5e2717f2f84 => 84
	i64 7060448593242414269, ; 140: System.Security.Cryptography.Xml => 0x61fbc096731edcbd => 88
	i64 7083547580668757502, ; 141: System.Private.Xml.Linq.dll => 0x624dd0fe8f56c5fe => 154
	i64 7112547816752919026, ; 142: System.IO.FileSystem => 0x62b4d88e3189b1f2 => 141
	i64 7270811800166795866, ; 143: System.Linq => 0x64e71ccf51a90a5a => 144
	i64 7331765743953618630, ; 144: Microsoft.AspNetCore.Http.dll => 0x65bfaa1948bba6c6 => 50
	i64 7338192458477945005, ; 145: System.Reflection => 0x65d67f295d0740ad => 158
	i64 7377312882064240630, ; 146: System.ComponentModel.TypeConverter.dll => 0x66617afac45a2ff6 => 127
	i64 7488575175965059935, ; 147: System.Xml.Linq.dll => 0x67ecc3724534ab5f => 182
	i64 7489048572193775167, ; 148: System.ObjectModel => 0x67ee71ff6b419e3f => 151
	i64 7496222613193209122, ; 149: System.IdentityModel.Tokens.Jwt => 0x6807eec000a1b522 => 87
	i64 7503526963013706253, ; 150: System.ServiceModel.dll => 0x6821e20478ff620d => 79
	i64 7654504624184590948, ; 151: System.Net.Http => 0x6a3a4366801b8264 => 146
	i64 7714652370974252055, ; 152: System.Private.CoreLib => 0x6b0ff375198b9c17 => 189
	i64 7735176074855944702, ; 153: Microsoft.CSharp => 0x6b58dda848e391fe => 118
	i64 7735352534559001595, ; 154: Xamarin.Kotlin.StdLib.dll => 0x6b597e2582ce8bfb => 115
	i64 7742555799473854801, ; 155: it\Microsoft.Maui.Controls.resources.dll => 0x6b73157a51479951 => 14
	i64 7836164640616011524, ; 156: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x6cbfa6390d64d704 => 91
	i64 7972383140441761405, ; 157: Microsoft.Extensions.Caching.Abstractions.dll => 0x6ea3983a0b58267d => 57
	i64 7975724199463739455, ; 158: sk\Microsoft.Maui.Controls.resources.dll => 0x6eaf76e6f785e03f => 25
	i64 8064050204834738623, ; 159: System.Collections.dll => 0x6fe942efa61731bf => 124
	i64 8083354569033831015, ; 160: Xamarin.AndroidX.Lifecycle.Common.dll => 0x702dd82730cad267 => 100
	i64 8087206902342787202, ; 161: System.Diagnostics.DiagnosticSource => 0x703b87d46f3aa082 => 131
	i64 8108129031893776750, ; 162: ko\Microsoft.Maui.Controls.resources.dll => 0x7085dc65530f796e => 16
	i64 8113615946733131500, ; 163: System.Reflection.Extensions => 0x70995ab73cf916ec => 156
	i64 8167236081217502503, ; 164: Java.Interop.dll => 0x7157d9f1a9b8fd27 => 190
	i64 8185542183669246576, ; 165: System.Collections => 0x7198e33f4794aa70 => 124
	i64 8195406069771384777, ; 166: Firebase.Storage.dll => 0x71bbee663acdb7c9 => 38
	i64 8246048515196606205, ; 167: Microsoft.Maui.Graphics.dll => 0x726fd96f64ee56fd => 77
	i64 8290740647658429042, ; 168: System.Runtime.Extensions => 0x730ea0b15c929a72 => 160
	i64 8368701292315763008, ; 169: System.Security.Cryptography => 0x7423997c6fd56140 => 172
	i64 8386351099740279196, ; 170: zh-HK\Microsoft.Maui.Controls.resources.dll => 0x74624de475b9d19c => 31
	i64 8399132193771933415, ; 171: Microsoft.Extensions.WebEncoders => 0x748fb63acf52cee7 => 70
	i64 8400357532724379117, ; 172: Xamarin.AndroidX.Navigation.UI.dll => 0x749410ab44503ded => 108
	i64 8470680757392014285, ; 173: System.Reactive.Linq => 0x758de744ee167bcd => 85
	i64 8562358305470590539, ; 174: System.Reactive.PlatformServices.dll => 0x76d39b837530ae4b => 86
	i64 8563666267364444763, ; 175: System.Private.Uri => 0x76d841191140ca5b => 153
	i64 8611142787134128904, ; 176: Microsoft.AspNetCore.Hosting.Server.Abstractions.dll => 0x7780ecbdb94c0308 => 49
	i64 8626175481042262068, ; 177: Java.Interop => 0x77b654e585b55834 => 190
	i64 8638972117149407195, ; 178: Microsoft.CSharp.dll => 0x77e3cb5e8b31d7db => 118
	i64 8639588376636138208, ; 179: Xamarin.AndroidX.Navigation.Runtime => 0x77e5fbdaa2fda2e0 => 107
	i64 8646252517957300335, ; 180: jose-jwt.dll => 0x77fda8daf32bf06f => 39
	i64 8648495978913578441, ; 181: Microsoft.Win32.Registry.dll => 0x7805a1456889bdc9 => 119
	i64 8677882282824630478, ; 182: pt-BR\Microsoft.Maui.Controls.resources => 0x786e07f5766b00ce => 21
	i64 8725526185868997716, ; 183: System.Diagnostics.DiagnosticSource.dll => 0x79174bd613173454 => 131
	i64 8941376889969657626, ; 184: System.Xml.XDocument => 0x7c1626e87187471a => 184
	i64 9020037700568894461, ; 185: System.Reactive.Core => 0x7d2d9c7f9b0a4bfd => 83
	i64 9041985878101337471, ; 186: BouncyCastle.Crypto => 0x7d7b963fe854257f => 82
	i64 9045785047181495996, ; 187: zh-HK\Microsoft.Maui.Controls.resources => 0x7d891592e3cb0ebc => 31
	i64 9073964088825785326, ; 188: FirebaseAuth => 0x7ded32434b1cabee => 37
	i64 9111603110219107042, ; 189: Microsoft.Extensions.Caching.Memory => 0x7e72eac0def44ae2 => 58
	i64 9312692141327339315, ; 190: Xamarin.AndroidX.ViewPager2 => 0x813d54296a634f33 => 113
	i64 9324707631942237306, ; 191: Xamarin.AndroidX.AppCompat => 0x8168042fd44a7c7a => 90
	i64 9363564275759486853, ; 192: el\Microsoft.Maui.Controls.resources.dll => 0x81f21019382e9785 => 5
	i64 9413000421947348542, ; 193: Microsoft.AspNetCore.Hosting.Abstractions.dll => 0x82a1b202f4c6163e => 48
	i64 9419392115832876195, ; 194: System.Reactive.PlatformServices => 0x82b8673928556ca3 => 86
	i64 9427266486299436557, ; 195: Microsoft.IdentityModel.Logging.dll => 0x82d460ebe6d2a60d => 71
	i64 9551379474083066910, ; 196: uk\Microsoft.Maui.Controls.resources.dll => 0x848d5106bbadb41e => 29
	i64 9584643793929893533, ; 197: System.IO.dll => 0x85037ebfbbd7f69d => 142
	i64 9659729154652888475, ; 198: System.Text.RegularExpressions => 0x860e407c9991dd9b => 178
	i64 9678050649315576968, ; 199: Xamarin.AndroidX.CoordinatorLayout.dll => 0x864f57c9feb18c88 => 94
	i64 9702891218465930390, ; 200: System.Collections.NonGeneric.dll => 0x86a79827b2eb3c96 => 122
	i64 9773637193738963987, ; 201: ca\Microsoft.Maui.Controls.resources.dll => 0x87a2ef3ea85b4c13 => 1
	i64 9808709177481450983, ; 202: Mono.Android.dll => 0x881f890734e555e7 => 192
	i64 9864374015518639636, ; 203: Microsoft.AspNetCore.Cryptography.Internal => 0x88e54be746950614 => 45
	i64 9956195530459977388, ; 204: Microsoft.Maui => 0x8a2b8315b36616ac => 75
	i64 9994308163963284983, ; 205: Newtonsoft.Json.Bson.dll => 0x8ab2ea52b0d16df7 => 81
	i64 10038780035334861115, ; 206: System.Net.Http.dll => 0x8b50e941206af13b => 146
	i64 10051358222726253779, ; 207: System.Private.Xml => 0x8b7d990c97ccccd3 => 155
	i64 10092835686693276772, ; 208: Microsoft.Maui.Controls => 0x8c10f49539bd0c64 => 73
	i64 10143853363526200146, ; 209: da\Microsoft.Maui.Controls.resources => 0x8cc634e3c2a16b52 => 3
	i64 10209869394718195525, ; 210: nl\Microsoft.Maui.Controls.resources.dll => 0x8db0be1ecb4f7f45 => 19
	i64 10229024438826829339, ; 211: Xamarin.AndroidX.CustomView => 0x8df4cb880b10061b => 97
	i64 10243523786148452761, ; 212: Microsoft.AspNetCore.Http.Abstractions => 0x8e284e9c69a49999 => 51
	i64 10360651442923773544, ; 213: System.Text.Encoding => 0x8fc86d98211c1e68 => 176
	i64 10406448008575299332, ; 214: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x906b2153fcb3af04 => 116
	i64 10430153318873392755, ; 215: Xamarin.AndroidX.Core => 0x90bf592ea44f6673 => 95
	i64 10458986597687352396, ; 216: Microsoft.AspNetCore.Routing.Abstractions => 0x9125c8e581b9dc4c => 55
	i64 10506226065143327199, ; 217: ca\Microsoft.Maui.Controls.resources => 0x91cd9cf11ed169df => 1
	i64 10566960649245365243, ; 218: System.Globalization.dll => 0x92a562b96dcd13fb => 137
	i64 10714184849103829812, ; 219: System.Runtime.Extensions.dll => 0x94b06e5aa4b4bb34 => 160
	i64 10761706286639228993, ; 220: zh-Hant\Microsoft.Maui.Controls.resources.dll => 0x955942d988382841 => 33
	i64 10785150219063592792, ; 221: System.Net.Primitives => 0x95ac8cfb68830758 => 147
	i64 10964653383833615866, ; 222: System.Diagnostics.Tracing => 0x982a4628ccaffdfa => 134
	i64 11002576679268595294, ; 223: Microsoft.Extensions.Logging.Abstractions => 0x98b1013215cd365e => 66
	i64 11009005086950030778, ; 224: Microsoft.Maui.dll => 0x98c7d7cc621ffdba => 75
	i64 11050168729868392624, ; 225: Microsoft.AspNetCore.Http.Features => 0x995a15e9dbef58b0 => 53
	i64 11103970607964515343, ; 226: hu\Microsoft.Maui.Controls.resources => 0x9a193a6fc41a6c0f => 12
	i64 11156122287428000958, ; 227: th\Microsoft.Maui.Controls.resources.dll => 0x9ad2821cdcf6dcbe => 27
	i64 11157797727133427779, ; 228: fr\Microsoft.Maui.Controls.resources.dll => 0x9ad875ea9172e843 => 8
	i64 11162124722117608902, ; 229: Xamarin.AndroidX.ViewPager => 0x9ae7d54b986d05c6 => 112
	i64 11220793807500858938, ; 230: ja\Microsoft.Maui.Controls.resources => 0x9bb8448481fdd63a => 15
	i64 11226290749488709958, ; 231: Microsoft.Extensions.Options.dll => 0x9bcbcbf50c874146 => 68
	i64 11340910727871153756, ; 232: Xamarin.AndroidX.CursorAdapter => 0x9d630238642d465c => 96
	i64 11485890710487134646, ; 233: System.Runtime.InteropServices => 0x9f6614bf0f8b71b6 => 161
	i64 11518296021396496455, ; 234: id\Microsoft.Maui.Controls.resources => 0x9fd9353475222047 => 13
	i64 11529969570048099689, ; 235: Xamarin.AndroidX.ViewPager.dll => 0xa002ae3c4dc7c569 => 112
	i64 11530571088791430846, ; 236: Microsoft.Extensions.Logging => 0xa004d1504ccd66be => 65
	i64 11597940890313164233, ; 237: netstandard => 0xa0f429ca8d1805c9 => 188
	i64 11743665907891708234, ; 238: System.Threading.Tasks => 0xa2f9e1ec30c0214a => 179
	i64 11855031688536399763, ; 239: vi\Microsoft.Maui.Controls.resources.dll => 0xa485888294361f93 => 30
	i64 12102847907131387746, ; 240: System.Buffers => 0xa7f5f40c43256f62 => 120
	i64 12123043025855404482, ; 241: System.Reflection.Extensions.dll => 0xa83db366c0e359c2 => 156
	i64 12201331334810686224, ; 242: System.Runtime.Serialization.Primitives.dll => 0xa953d6341e3bd310 => 165
	i64 12441092376399691269, ; 243: Microsoft.AspNetCore.Authentication.Abstractions.dll => 0xaca7a399c11fbe05 => 42
	i64 12451044538927396471, ; 244: Xamarin.AndroidX.Fragment.dll => 0xaccaff0a2955b677 => 99
	i64 12466513435562512481, ; 245: Xamarin.AndroidX.Loader.dll => 0xad01f3eb52569061 => 104
	i64 12475113361194491050, ; 246: _Microsoft.Android.Resource.Designer.dll => 0xad2081818aba1caa => 34
	i64 12517810545449516888, ; 247: System.Diagnostics.TraceSource.dll => 0xadb8325e6f283f58 => 133
	i64 12528155905152483962, ; 248: Firebase.Auth => 0xaddcf36b3153827a => 35
	i64 12538491095302438457, ; 249: Xamarin.AndroidX.CardView.dll => 0xae01ab382ae67e39 => 92
	i64 12550732019250633519, ; 250: System.IO.Compression => 0xae2d28465e8e1b2f => 139
	i64 12700543734426720211, ; 251: Xamarin.AndroidX.Collection => 0xb041653c70d157d3 => 93
	i64 12708238894395270091, ; 252: System.IO => 0xb05cbbf17d3ba3cb => 142
	i64 12708922737231849740, ; 253: System.Text.Encoding.Extensions => 0xb05f29e50e96e90c => 175
	i64 12843321153144804894, ; 254: Microsoft.Extensions.Primitives => 0xb23ca48abd74d61e => 69
	i64 12989346753972519995, ; 255: ar\Microsoft.Maui.Controls.resources.dll => 0xb4436e0d5ee7c43b => 0
	i64 13005833372463390146, ; 256: pt-BR\Microsoft.Maui.Controls.resources.dll => 0xb47e008b5d99ddc2 => 21
	i64 13068258254871114833, ; 257: System.Runtime.Serialization.Formatters.dll => 0xb55bc7a4eaa8b451 => 164
	i64 13081516019875753442, ; 258: BouncyCastle.Crypto.dll => 0xb58ae182e046ade2 => 82
	i64 13086625805112021739, ; 259: Microsoft.AspNetCore.DataProtection.Abstractions.dll => 0xb59d08d5762992eb => 47
	i64 13308002692117796025, ; 260: Microsoft.AspNetCore.Routing.Abstractions.dll => 0xb8af85f08d9f94b9 => 55
	i64 13343850469010654401, ; 261: Mono.Android.Runtime.dll => 0xb92ee14d854f44c1 => 191
	i64 13381594904270902445, ; 262: he\Microsoft.Maui.Controls.resources => 0xb9b4f9aaad3e94ad => 9
	i64 13404984788036896679, ; 263: Microsoft.AspNetCore.Http.Abstractions.dll => 0xba0812a45e7447a7 => 51
	i64 13433674248395881694, ; 264: jose-jwt => 0xba6dff8de3f2fcde => 39
	i64 13463706743370286408, ; 265: System.Private.DataContractSerialization.dll => 0xbad8b1f3069e0548 => 152
	i64 13465488254036897740, ; 266: Xamarin.Kotlin.StdLib => 0xbadf06394d106fcc => 115
	i64 13540124433173649601, ; 267: vi\Microsoft.Maui.Controls.resources => 0xbbe82f6eede718c1 => 30
	i64 13550417756503177631, ; 268: Microsoft.Extensions.FileProviders.Abstractions.dll => 0xbc0cc1280684799f => 63
	i64 13572454107664307259, ; 269: Xamarin.AndroidX.RecyclerView.dll => 0xbc5b0b19d99f543b => 109
	i64 13702626353344114072, ; 270: System.Diagnostics.Tools.dll => 0xbe29821198fb6d98 => 132
	i64 13713329104121190199, ; 271: System.Dynamic.Runtime => 0xbe4f8829f32b5737 => 135
	i64 13717397318615465333, ; 272: System.ComponentModel.Primitives.dll => 0xbe5dfc2ef2f87d75 => 126
	i64 13785920100479815181, ; 273: DaliApp.dll => 0xbf516d4a5b044e0d => 117
	i64 13881769479078963060, ; 274: System.Console.dll => 0xc0a5f3cade5c6774 => 129
	i64 13921917134693230900, ; 275: Microsoft.AspNetCore.WebUtilities => 0xc13495df5dd06934 => 56
	i64 13959074834287824816, ; 276: Xamarin.AndroidX.Fragment => 0xc1b8989a7ad20fb0 => 99
	i64 14124974489674258913, ; 277: Xamarin.AndroidX.CardView => 0xc405fd76067d19e1 => 92
	i64 14125464355221830302, ; 278: System.Threading.dll => 0xc407bafdbc707a9e => 181
	i64 14212104595480609394, ; 279: System.Security.Cryptography.Cng.dll => 0xc53b89d4a4518272 => 169
	i64 14254574811015963973, ; 280: System.Text.Encoding.Extensions.dll => 0xc5d26c4442d66545 => 175
	i64 14261232074598307362, ; 281: Microsoft.AspNetCore.Mvc.Abstractions => 0xc5ea130339d6d622 => 54
	i64 14327695147300244862, ; 282: System.Reflection.dll => 0xc6d632d338eb4d7e => 158
	i64 14327709162229390963, ; 283: System.Security.Cryptography.X509Certificates => 0xc6d63f9253cade73 => 171
	i64 14349907877893689639, ; 284: ro\Microsoft.Maui.Controls.resources.dll => 0xc7251d2f956ed127 => 23
	i64 14461014870687870182, ; 285: System.Net.Requests.dll => 0xc8afd8683afdece6 => 148
	i64 14464374589798375073, ; 286: ru\Microsoft.Maui.Controls.resources => 0xc8bbc80dcb1e5ea1 => 24
	i64 14491877563792607819, ; 287: zh-Hans\Microsoft.Maui.Controls.resources.dll => 0xc91d7ddcee4fca4b => 32
	i64 14528548208938697926, ; 288: Microsoft.AspNetCore.Mvc.Abstractions.dll => 0xc99fc59ed7edc4c6 => 54
	i64 14551742072151931844, ; 289: System.Text.Encodings.Web.dll => 0xc9f22c50f1b8fbc4 => 177
	i64 14561513370130550166, ; 290: System.Security.Cryptography.Primitives.dll => 0xca14e3428abb8d96 => 170
	i64 14610046442689856844, ; 291: cs\Microsoft.Maui.Controls.resources.dll => 0xcac14fd5107d054c => 2
	i64 14622043554576106986, ; 292: System.Runtime.Serialization.Formatters => 0xcaebef2458cc85ea => 164
	i64 14669215534098758659, ; 293: Microsoft.Extensions.DependencyInjection.dll => 0xcb9385ceb3993c03 => 61
	i64 14705122255218365489, ; 294: ko\Microsoft.Maui.Controls.resources => 0xcc1316c7b0fb5431 => 16
	i64 14735017007120366644, ; 295: ja\Microsoft.Maui.Controls.resources.dll => 0xcc7d4be604bfbc34 => 15
	i64 14744092281598614090, ; 296: zh-Hans\Microsoft.Maui.Controls.resources => 0xcc9d89d004439a4a => 32
	i64 14832630590065248058, ; 297: System.Security.Claims => 0xcdd816ef5d6e873a => 167
	i64 14852515768018889994, ; 298: Xamarin.AndroidX.CursorAdapter.dll => 0xce1ebc6625a76d0a => 96
	i64 14904040806490515477, ; 299: ar\Microsoft.Maui.Controls.resources => 0xced5ca2604cb2815 => 0
	i64 14912225920358050525, ; 300: System.Security.Principal.Windows => 0xcef2de7759506add => 173
	i64 14954917835170835695, ; 301: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xcf8a8a895a82ecef => 62
	i64 14987728460634540364, ; 302: System.IO.Compression.dll => 0xcfff1ba06622494c => 139
	i64 15076659072870671916, ; 303: System.ObjectModel.dll => 0xd13b0d8c1620662c => 151
	i64 15111608613780139878, ; 304: ms\Microsoft.Maui.Controls.resources => 0xd1b737f831192f66 => 17
	i64 15115185479366240210, ; 305: System.IO.Compression.Brotli.dll => 0xd1c3ed1c1bc467d2 => 138
	i64 15133485256822086103, ; 306: System.Linq.dll => 0xd204f0a9127dd9d7 => 144
	i64 15203009853192377507, ; 307: pt\Microsoft.Maui.Controls.resources.dll => 0xd2fbf0e9984b94a3 => 22
	i64 15227001540531775957, ; 308: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd3512d3999b8e9d5 => 60
	i64 15234786388537674379, ; 309: System.Dynamic.Runtime.dll => 0xd36cd580c5be8a8b => 135
	i64 15370334346939861994, ; 310: Xamarin.AndroidX.Core.dll => 0xd54e65a72c560bea => 95
	i64 15391712275433856905, ; 311: Microsoft.Extensions.DependencyInjection.Abstractions => 0xd59a58c406411f89 => 62
	i64 15526743539506359484, ; 312: System.Text.Encoding.dll => 0xd77a12fc26de2cbc => 176
	i64 15527772828719725935, ; 313: System.Console => 0xd77dbb1e38cd3d6f => 129
	i64 15536481058354060254, ; 314: de\Microsoft.Maui.Controls.resources => 0xd79cab34eec75bde => 4
	i64 15541854775306130054, ; 315: System.Security.Cryptography.X509Certificates.dll => 0xd7afc292e8d49286 => 171
	i64 15565247197164990907, ; 316: Microsoft.AspNetCore.Http.Extensions => 0xd802dddb8c29f1bb => 52
	i64 15582737692548360875, ; 317: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xd841015ed86f6aab => 103
	i64 15592226634512578529, ; 318: Microsoft.AspNetCore.Authorization.dll => 0xd862b7834f81b7e1 => 44
	i64 15609085926864131306, ; 319: System.dll => 0xd89e9cf3334914ea => 186
	i64 15661133872274321916, ; 320: System.Xml.ReaderWriter.dll => 0xd9578647d4bfb1fc => 183
	i64 15710114879900314733, ; 321: Microsoft.Win32.Registry => 0xda058a3f5d096c6d => 119
	i64 15755368083429170162, ; 322: System.IO.FileSystem.Primitives => 0xdaa64fcbde529bf2 => 140
	i64 15783653065526199428, ; 323: el\Microsoft.Maui.Controls.resources => 0xdb0accd674b1c484 => 5
	i64 15817206913877585035, ; 324: System.Threading.Tasks.dll => 0xdb8201e29086ac8b => 179
	i64 15852824340364052161, ; 325: Microsoft.AspNetCore.Http.Features.dll => 0xdc008bbee610c6c1 => 53
	i64 15937190497610202713, ; 326: System.Security.Cryptography.Cng => 0xdd2c465197c97e59 => 169
	i64 15987609494471769098, ; 327: Firebase.Storage => 0xdddf662115a6fc0a => 38
	i64 16027684189145026053, ; 328: Microsoft.AspNetCore.DataProtection => 0xde6dc5da0a224e05 => 46
	i64 16046481083542319511, ; 329: Microsoft.Extensions.ObjectPool => 0xdeb08d870f90b197 => 67
	i64 16056281320585338352, ; 330: ru\Microsoft.Maui.Controls.resources.dll => 0xded35eca8f3a9df0 => 24
	i64 16153500642854367575, ; 331: Microsoft.Extensions.WebEncoders.dll => 0xe02cc33ff060f157 => 70
	i64 16154507427712707110, ; 332: System => 0xe03056ea4e39aa26 => 186
	i64 16266187189082433806, ; 333: System.Reactive.Core.dll => 0xe1bd1b110744a90e => 83
	i64 16288847719894691167, ; 334: nb\Microsoft.Maui.Controls.resources => 0xe20d9cb300c12d5f => 18
	i64 16321164108206115771, ; 335: Microsoft.Extensions.Logging.Abstractions.dll => 0xe2806c487e7b0bbb => 66
	i64 16337011941688632206, ; 336: System.Security.Principal.Windows.dll => 0xe2b8b9cdc3aa638e => 173
	i64 16523284800709429098, ; 337: Microsoft.AspNetCore.DataProtection.dll => 0xe54e7ffb6ce5876a => 46
	i64 16581642860983284673, ; 338: Firebase.Database.dll => 0xe61dd454294cf3c1 => 36
	i64 16649148416072044166, ; 339: Microsoft.Maui.Graphics => 0xe70da84600bb4e86 => 77
	i64 16677317093839702854, ; 340: Xamarin.AndroidX.Navigation.UI => 0xe771bb8960dd8b46 => 108
	i64 16803648858859583026, ; 341: ms\Microsoft.Maui.Controls.resources.dll => 0xe9328d9b8ab93632 => 17
	i64 16833383113903931215, ; 342: mscorlib => 0xe99c30c1484d7f4f => 187
	i64 16890310621557459193, ; 343: System.Text.RegularExpressions.dll => 0xea66700587f088f9 => 178
	i64 16942731696432749159, ; 344: sk\Microsoft.Maui.Controls.resources => 0xeb20acb622a01a67 => 25
	i64 16996613738374461477, ; 345: FirebaseAuth.dll => 0xebe01a24a4557825 => 37
	i64 16998075588627545693, ; 346: Xamarin.AndroidX.Navigation.Fragment => 0xebe54bb02d623e5d => 106
	i64 17008137082415910100, ; 347: System.Collections.NonGeneric => 0xec090a90408c8cd4 => 122
	i64 17031351772568316411, ; 348: Xamarin.AndroidX.Navigation.Common.dll => 0xec5b843380a769fb => 105
	i64 17062143951396181894, ; 349: System.ComponentModel.Primitives => 0xecc8e986518c9786 => 126
	i64 17124332465397484985, ; 350: Firebase.Database => 0xeda5d9a60fb4cdb9 => 36
	i64 17126545051278881272, ; 351: Microsoft.Net.Http.Headers.dll => 0xedadb5fbdb33b1f8 => 78
	i64 17137864900836977098, ; 352: Microsoft.IdentityModel.Tokens => 0xedd5ed53b705e9ca => 72
	i64 17201328579425343169, ; 353: System.ComponentModel.EventBasedAsync => 0xeeb76534d96c16c1 => 125
	i64 17203614576212522419, ; 354: pl\Microsoft.Maui.Controls.resources.dll => 0xeebf844ef3e135b3 => 20
	i64 17230721278011714856, ; 355: System.Private.Xml.Linq => 0xef1fd1b5c7a72d28 => 154
	i64 17310278548634113468, ; 356: hi\Microsoft.Maui.Controls.resources.dll => 0xf03a76a04e6695bc => 10
	i64 17333249706306540043, ; 357: System.Diagnostics.Tracing.dll => 0xf08c12c5bb8b920b => 134
	i64 17342750010158924305, ; 358: hi\Microsoft.Maui.Controls.resources => 0xf0add33f97ecc211 => 10
	i64 17509662556995089465, ; 359: System.Net.WebSockets.dll => 0xf2fed1534ea67439 => 149
	i64 17514990004910432069, ; 360: fr\Microsoft.Maui.Controls.resources => 0xf311be9c6f341f45 => 8
	i64 17623389608345532001, ; 361: pl\Microsoft.Maui.Controls.resources => 0xf492db79dfbef661 => 20
	i64 17627500474728259406, ; 362: System.Globalization => 0xf4a176498a351f4e => 137
	i64 17685921127322830888, ; 363: System.Diagnostics.Debug.dll => 0xf571038fafa74828 => 130
	i64 17704177640604968747, ; 364: Xamarin.AndroidX.Loader => 0xf5b1dfc36cac272b => 104
	i64 17710060891934109755, ; 365: Xamarin.AndroidX.Lifecycle.ViewModel => 0xf5c6c68c9e45303b => 102
	i64 17712670374920797664, ; 366: System.Runtime.InteropServices.dll => 0xf5d00bdc38bd3de0 => 161
	i64 17727188866493996799, ; 367: System.Net.Http.Formatting.dll => 0xf603a059f5a25eff => 40
	i64 17777860260071588075, ; 368: System.Runtime.Numerics.dll => 0xf6b7a5b72419c0eb => 163
	i64 17790600151040787804, ; 369: Microsoft.IdentityModel.Logging => 0xf6e4e89427cc055c => 71
	i64 17827813215687577648, ; 370: hr\Microsoft.Maui.Controls.resources.dll => 0xf7691da9f3129030 => 11
	i64 17838668724098252521, ; 371: System.Buffers.dll => 0xf78faeb0f5bf3ee9 => 120
	i64 17911643751311784505, ; 372: Microsoft.Net.Http.Headers => 0xf892f1178448ba39 => 78
	i64 17942426894774770628, ; 373: de\Microsoft.Maui.Controls.resources.dll => 0xf9004e329f771bc4 => 4
	i64 17992315986609351877, ; 374: System.Xml.XmlDocument.dll => 0xf9b18c0ffc6eacc5 => 185
	i64 18017743553296241350, ; 375: Microsoft.Extensions.Caching.Abstractions => 0xfa0be24cb44e92c6 => 57
	i64 18025913125965088385, ; 376: System.Threading => 0xfa28e87b91334681 => 181
	i64 18121036031235206392, ; 377: Xamarin.AndroidX.Navigation.Common => 0xfb7ada42d3d42cf8 => 105
	i64 18146411883821974900, ; 378: System.Formats.Asn1.dll => 0xfbd50176eb22c574 => 136
	i64 18146811631844267958, ; 379: System.ComponentModel.EventBasedAsync.dll => 0xfbd66d08820117b6 => 125
	i64 18245806341561545090, ; 380: System.Collections.Concurrent.dll => 0xfd3620327d587182 => 121
	i64 18305135509493619199, ; 381: Xamarin.AndroidX.Navigation.Runtime.dll => 0xfe08e7c2d8c199ff => 107
	i64 18324163916253801303, ; 382: it\Microsoft.Maui.Controls.resources => 0xfe4c81ff0a56ab57 => 14
	i64 18342408478508122430, ; 383: id\Microsoft.Maui.Controls.resources.dll => 0xfe8d53543697013e => 13
	i64 18358161419737137786, ; 384: he\Microsoft.Maui.Controls.resources.dll => 0xfec54a8ba8b6827a => 9
	i64 18428404840311395189 ; 385: System.Security.Cryptography.Xml.dll => 0xffbed8907bd99375 => 88
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [386 x i32] [
	i32 69, ; 0
	i32 192, ; 1
	i32 76, ; 2
	i32 64, ; 3
	i32 40, ; 4
	i32 143, ; 5
	i32 93, ; 6
	i32 110, ; 7
	i32 67, ; 8
	i32 157, ; 9
	i32 180, ; 10
	i32 128, ; 11
	i32 12, ; 12
	i32 98, ; 13
	i32 43, ; 14
	i32 157, ; 15
	i32 114, ; 16
	i32 117, ; 17
	i32 41, ; 18
	i32 106, ; 19
	i32 147, ; 20
	i32 73, ; 21
	i32 191, ; 22
	i32 180, ; 23
	i32 91, ; 24
	i32 103, ; 25
	i32 45, ; 26
	i32 80, ; 27
	i32 145, ; 28
	i32 153, ; 29
	i32 90, ; 30
	i32 6, ; 31
	i32 110, ; 32
	i32 28, ; 33
	i32 74, ; 34
	i32 168, ; 35
	i32 102, ; 36
	i32 80, ; 37
	i32 98, ; 38
	i32 121, ; 39
	i32 141, ; 40
	i32 101, ; 41
	i32 177, ; 42
	i32 94, ; 43
	i32 166, ; 44
	i32 89, ; 45
	i32 27, ; 46
	i32 72, ; 47
	i32 187, ; 48
	i32 61, ; 49
	i32 2, ; 50
	i32 149, ; 51
	i32 7, ; 52
	i32 114, ; 53
	i32 64, ; 54
	i32 44, ; 55
	i32 174, ; 56
	i32 100, ; 57
	i32 150, ; 58
	i32 163, ; 59
	i32 116, ; 60
	i32 63, ; 61
	i32 87, ; 62
	i32 76, ; 63
	i32 59, ; 64
	i32 111, ; 65
	i32 58, ; 66
	i32 189, ; 67
	i32 22, ; 68
	i32 166, ; 69
	i32 79, ; 70
	i32 60, ; 71
	i32 183, ; 72
	i32 59, ; 73
	i32 188, ; 74
	i32 109, ; 75
	i32 65, ; 76
	i32 132, ; 77
	i32 74, ; 78
	i32 148, ; 79
	i32 145, ; 80
	i32 47, ; 81
	i32 185, ; 82
	i32 165, ; 83
	i32 3, ; 84
	i32 155, ; 85
	i32 33, ; 86
	i32 128, ; 87
	i32 167, ; 88
	i32 143, ; 89
	i32 81, ; 90
	i32 127, ; 91
	i32 42, ; 92
	i32 52, ; 93
	i32 48, ; 94
	i32 28, ; 95
	i32 89, ; 96
	i32 111, ; 97
	i32 162, ; 98
	i32 18, ; 99
	i32 26, ; 100
	i32 159, ; 101
	i32 159, ; 102
	i32 123, ; 103
	i32 41, ; 104
	i32 56, ; 105
	i32 50, ; 106
	i32 123, ; 107
	i32 174, ; 108
	i32 162, ; 109
	i32 85, ; 110
	i32 130, ; 111
	i32 26, ; 112
	i32 29, ; 113
	i32 140, ; 114
	i32 138, ; 115
	i32 172, ; 116
	i32 43, ; 117
	i32 168, ; 118
	i32 113, ; 119
	i32 136, ; 120
	i32 170, ; 121
	i32 23, ; 122
	i32 35, ; 123
	i32 152, ; 124
	i32 6, ; 125
	i32 34, ; 126
	i32 101, ; 127
	i32 7, ; 128
	i32 11, ; 129
	i32 97, ; 130
	i32 68, ; 131
	i32 84, ; 132
	i32 19, ; 133
	i32 133, ; 134
	i32 184, ; 135
	i32 182, ; 136
	i32 150, ; 137
	i32 49, ; 138
	i32 84, ; 139
	i32 88, ; 140
	i32 154, ; 141
	i32 141, ; 142
	i32 144, ; 143
	i32 50, ; 144
	i32 158, ; 145
	i32 127, ; 146
	i32 182, ; 147
	i32 151, ; 148
	i32 87, ; 149
	i32 79, ; 150
	i32 146, ; 151
	i32 189, ; 152
	i32 118, ; 153
	i32 115, ; 154
	i32 14, ; 155
	i32 91, ; 156
	i32 57, ; 157
	i32 25, ; 158
	i32 124, ; 159
	i32 100, ; 160
	i32 131, ; 161
	i32 16, ; 162
	i32 156, ; 163
	i32 190, ; 164
	i32 124, ; 165
	i32 38, ; 166
	i32 77, ; 167
	i32 160, ; 168
	i32 172, ; 169
	i32 31, ; 170
	i32 70, ; 171
	i32 108, ; 172
	i32 85, ; 173
	i32 86, ; 174
	i32 153, ; 175
	i32 49, ; 176
	i32 190, ; 177
	i32 118, ; 178
	i32 107, ; 179
	i32 39, ; 180
	i32 119, ; 181
	i32 21, ; 182
	i32 131, ; 183
	i32 184, ; 184
	i32 83, ; 185
	i32 82, ; 186
	i32 31, ; 187
	i32 37, ; 188
	i32 58, ; 189
	i32 113, ; 190
	i32 90, ; 191
	i32 5, ; 192
	i32 48, ; 193
	i32 86, ; 194
	i32 71, ; 195
	i32 29, ; 196
	i32 142, ; 197
	i32 178, ; 198
	i32 94, ; 199
	i32 122, ; 200
	i32 1, ; 201
	i32 192, ; 202
	i32 45, ; 203
	i32 75, ; 204
	i32 81, ; 205
	i32 146, ; 206
	i32 155, ; 207
	i32 73, ; 208
	i32 3, ; 209
	i32 19, ; 210
	i32 97, ; 211
	i32 51, ; 212
	i32 176, ; 213
	i32 116, ; 214
	i32 95, ; 215
	i32 55, ; 216
	i32 1, ; 217
	i32 137, ; 218
	i32 160, ; 219
	i32 33, ; 220
	i32 147, ; 221
	i32 134, ; 222
	i32 66, ; 223
	i32 75, ; 224
	i32 53, ; 225
	i32 12, ; 226
	i32 27, ; 227
	i32 8, ; 228
	i32 112, ; 229
	i32 15, ; 230
	i32 68, ; 231
	i32 96, ; 232
	i32 161, ; 233
	i32 13, ; 234
	i32 112, ; 235
	i32 65, ; 236
	i32 188, ; 237
	i32 179, ; 238
	i32 30, ; 239
	i32 120, ; 240
	i32 156, ; 241
	i32 165, ; 242
	i32 42, ; 243
	i32 99, ; 244
	i32 104, ; 245
	i32 34, ; 246
	i32 133, ; 247
	i32 35, ; 248
	i32 92, ; 249
	i32 139, ; 250
	i32 93, ; 251
	i32 142, ; 252
	i32 175, ; 253
	i32 69, ; 254
	i32 0, ; 255
	i32 21, ; 256
	i32 164, ; 257
	i32 82, ; 258
	i32 47, ; 259
	i32 55, ; 260
	i32 191, ; 261
	i32 9, ; 262
	i32 51, ; 263
	i32 39, ; 264
	i32 152, ; 265
	i32 115, ; 266
	i32 30, ; 267
	i32 63, ; 268
	i32 109, ; 269
	i32 132, ; 270
	i32 135, ; 271
	i32 126, ; 272
	i32 117, ; 273
	i32 129, ; 274
	i32 56, ; 275
	i32 99, ; 276
	i32 92, ; 277
	i32 181, ; 278
	i32 169, ; 279
	i32 175, ; 280
	i32 54, ; 281
	i32 158, ; 282
	i32 171, ; 283
	i32 23, ; 284
	i32 148, ; 285
	i32 24, ; 286
	i32 32, ; 287
	i32 54, ; 288
	i32 177, ; 289
	i32 170, ; 290
	i32 2, ; 291
	i32 164, ; 292
	i32 61, ; 293
	i32 16, ; 294
	i32 15, ; 295
	i32 32, ; 296
	i32 167, ; 297
	i32 96, ; 298
	i32 0, ; 299
	i32 173, ; 300
	i32 62, ; 301
	i32 139, ; 302
	i32 151, ; 303
	i32 17, ; 304
	i32 138, ; 305
	i32 144, ; 306
	i32 22, ; 307
	i32 60, ; 308
	i32 135, ; 309
	i32 95, ; 310
	i32 62, ; 311
	i32 176, ; 312
	i32 129, ; 313
	i32 4, ; 314
	i32 171, ; 315
	i32 52, ; 316
	i32 103, ; 317
	i32 44, ; 318
	i32 186, ; 319
	i32 183, ; 320
	i32 119, ; 321
	i32 140, ; 322
	i32 5, ; 323
	i32 179, ; 324
	i32 53, ; 325
	i32 169, ; 326
	i32 38, ; 327
	i32 46, ; 328
	i32 67, ; 329
	i32 24, ; 330
	i32 70, ; 331
	i32 186, ; 332
	i32 83, ; 333
	i32 18, ; 334
	i32 66, ; 335
	i32 173, ; 336
	i32 46, ; 337
	i32 36, ; 338
	i32 77, ; 339
	i32 108, ; 340
	i32 17, ; 341
	i32 187, ; 342
	i32 178, ; 343
	i32 25, ; 344
	i32 37, ; 345
	i32 106, ; 346
	i32 122, ; 347
	i32 105, ; 348
	i32 126, ; 349
	i32 36, ; 350
	i32 78, ; 351
	i32 72, ; 352
	i32 125, ; 353
	i32 20, ; 354
	i32 154, ; 355
	i32 10, ; 356
	i32 134, ; 357
	i32 10, ; 358
	i32 149, ; 359
	i32 8, ; 360
	i32 20, ; 361
	i32 137, ; 362
	i32 130, ; 363
	i32 104, ; 364
	i32 102, ; 365
	i32 161, ; 366
	i32 40, ; 367
	i32 163, ; 368
	i32 71, ; 369
	i32 11, ; 370
	i32 120, ; 371
	i32 78, ; 372
	i32 4, ; 373
	i32 185, ; 374
	i32 57, ; 375
	i32 181, ; 376
	i32 105, ; 377
	i32 136, ; 378
	i32 125, ; 379
	i32 121, ; 380
	i32 107, ; 381
	i32 14, ; 382
	i32 13, ; 383
	i32 9, ; 384
	i32 88 ; 385
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.1xx @ af27162bee43b7fecdca59b4f67aa8c175cbc875"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
