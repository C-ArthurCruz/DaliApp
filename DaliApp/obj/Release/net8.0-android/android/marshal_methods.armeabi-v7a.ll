; ModuleID = 'marshal_methods.armeabi-v7a.ll'
source_filename = "marshal_methods.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [193 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [386 x i32] [
	i32 38948123, ; 0: ar\Microsoft.Maui.Controls.resources.dll => 0x2524d1b => 0
	i32 39109920, ; 1: Newtonsoft.Json.dll => 0x254c520 => 80
	i32 39485524, ; 2: System.Net.WebSockets.dll => 0x25a8054 => 149
	i32 42244203, ; 3: he\Microsoft.Maui.Controls.resources.dll => 0x284986b => 9
	i32 42639949, ; 4: System.Threading.Thread => 0x28aa24d => 180
	i32 67008169, ; 5: zh-Hant\Microsoft.Maui.Controls.resources => 0x3fe76a9 => 33
	i32 68219467, ; 6: System.Security.Cryptography.Primitives => 0x410f24b => 170
	i32 72070932, ; 7: Microsoft.Maui.Graphics.dll => 0x44bb714 => 77
	i32 83768722, ; 8: Microsoft.AspNetCore.Cryptography.Internal => 0x4fe3592 => 45
	i32 83839681, ; 9: ms\Microsoft.Maui.Controls.resources.dll => 0x4ff4ac1 => 17
	i32 117431740, ; 10: System.Runtime.InteropServices => 0x6ffddbc => 161
	i32 136584136, ; 11: zh-Hans\Microsoft.Maui.Controls.resources.dll => 0x8241bc8 => 32
	i32 140062828, ; 12: sk\Microsoft.Maui.Controls.resources.dll => 0x859306c => 25
	i32 149972175, ; 13: System.Security.Cryptography.Primitives.dll => 0x8f064cf => 170
	i32 165246403, ; 14: Xamarin.AndroidX.Collection.dll => 0x9d975c3 => 93
	i32 176714968, ; 15: Microsoft.AspNetCore.WebUtilities.dll => 0xa8874d8 => 56
	i32 182336117, ; 16: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0xade3a75 => 111
	i32 205061960, ; 17: System.ComponentModel => 0xc38ff48 => 128
	i32 220171995, ; 18: System.Diagnostics.Debug => 0xd1f8edb => 130
	i32 230752869, ; 19: Microsoft.CSharp.dll => 0xdc10265 => 118
	i32 231814094, ; 20: System.Globalization => 0xdd133ce => 137
	i32 300686228, ; 21: Microsoft.AspNetCore.Authentication.Abstractions.dll => 0x11ec1b94 => 42
	i32 317674968, ; 22: vi\Microsoft.Maui.Controls.resources => 0x12ef55d8 => 30
	i32 318968648, ; 23: Xamarin.AndroidX.Activity.dll => 0x13031348 => 89
	i32 321963286, ; 24: fr\Microsoft.Maui.Controls.resources.dll => 0x1330c516 => 8
	i32 342366114, ; 25: Xamarin.AndroidX.Lifecycle.Common => 0x146817a2 => 100
	i32 379916513, ; 26: System.Threading.Thread.dll => 0x16a510e1 => 180
	i32 385762202, ; 27: System.Memory.dll => 0x16fe439a => 145
	i32 395744057, ; 28: _Microsoft.Android.Resource.Designer => 0x17969339 => 34
	i32 409257351, ; 29: tr\Microsoft.Maui.Controls.resources.dll => 0x1864c587 => 28
	i32 442565967, ; 30: System.Collections => 0x1a61054f => 124
	i32 450948140, ; 31: Xamarin.AndroidX.Fragment.dll => 0x1ae0ec2c => 99
	i32 451504562, ; 32: System.Security.Cryptography.X509Certificates => 0x1ae969b2 => 171
	i32 459347974, ; 33: System.Runtime.Serialization.Primitives.dll => 0x1b611806 => 165
	i32 465846621, ; 34: mscorlib => 0x1bc4415d => 187
	i32 469710990, ; 35: System.dll => 0x1bff388e => 186
	i32 489220957, ; 36: es\Microsoft.Maui.Controls.resources.dll => 0x1d28eb5d => 6
	i32 490002678, ; 37: Microsoft.AspNetCore.Hosting.Server.Abstractions.dll => 0x1d34d8f6 => 49
	i32 498788369, ; 38: System.ObjectModel => 0x1dbae811 => 151
	i32 513247710, ; 39: Microsoft.Extensions.Primitives.dll => 0x1e9789de => 69
	i32 538707440, ; 40: th\Microsoft.Maui.Controls.resources.dll => 0x201c05f0 => 27
	i32 539058512, ; 41: Microsoft.Extensions.Logging => 0x20216150 => 65
	i32 540030774, ; 42: System.IO.FileSystem.dll => 0x20303736 => 141
	i32 545304856, ; 43: System.Runtime.Extensions => 0x2080b118 => 160
	i32 562488221, ; 44: System.ServiceModel => 0x2186e39d => 79
	i32 577335427, ; 45: System.Security.Cryptography.Cng => 0x22697083 => 169
	i32 601719167, ; 46: FirebaseAuth.dll => 0x23dd817f => 37
	i32 613668793, ; 47: System.Security.Cryptography.Algorithms => 0x2493d7b9 => 168
	i32 627609679, ; 48: Xamarin.AndroidX.CustomView => 0x2568904f => 97
	i32 627931235, ; 49: nl\Microsoft.Maui.Controls.resources => 0x256d7863 => 19
	i32 662205335, ; 50: System.Text.Encodings.Web.dll => 0x27787397 => 177
	i32 672442732, ; 51: System.Collections.Concurrent => 0x2814a96c => 121
	i32 690569205, ; 52: System.Xml.Linq.dll => 0x29293ff5 => 182
	i32 722857257, ; 53: System.Runtime.Loader.dll => 0x2b15ed29 => 162
	i32 759454413, ; 54: System.Net.Requests => 0x2d445acd => 148
	i32 775507847, ; 55: System.IO.Compression => 0x2e394f87 => 139
	i32 777317022, ; 56: sk\Microsoft.Maui.Controls.resources => 0x2e54ea9e => 25
	i32 789151979, ; 57: Microsoft.Extensions.Options => 0x2f0980eb => 68
	i32 823281589, ; 58: System.Private.Uri.dll => 0x311247b5 => 153
	i32 830298997, ; 59: System.IO.Compression.Brotli => 0x317d5b75 => 138
	i32 831745141, ; 60: System.Reactive.Linq => 0x31936c75 => 85
	i32 869139383, ; 61: hi\Microsoft.Maui.Controls.resources.dll => 0x33ce03b7 => 10
	i32 877678880, ; 62: System.Globalization.dll => 0x34505120 => 137
	i32 880668424, ; 63: ru\Microsoft.Maui.Controls.resources.dll => 0x347def08 => 24
	i32 884677178, ; 64: DaliApp.dll => 0x34bb1a3a => 117
	i32 904024072, ; 65: System.ComponentModel.Primitives.dll => 0x35e25008 => 126
	i32 918734561, ; 66: pt-BR\Microsoft.Maui.Controls.resources.dll => 0x36c2c6e1 => 21
	i32 955402788, ; 67: Newtonsoft.Json => 0x38f24a24 => 80
	i32 961460050, ; 68: it\Microsoft.Maui.Controls.resources.dll => 0x394eb752 => 14
	i32 967690846, ; 69: Xamarin.AndroidX.Lifecycle.Common.dll => 0x39adca5e => 100
	i32 975236339, ; 70: System.Diagnostics.Tracing => 0x3a20ecf3 => 134
	i32 975874589, ; 71: System.Xml.XDocument => 0x3a2aaa1d => 184
	i32 986514023, ; 72: System.Private.DataContractSerialization.dll => 0x3acd0267 => 152
	i32 987214855, ; 73: System.Diagnostics.Tools => 0x3ad7b407 => 132
	i32 990727110, ; 74: ro\Microsoft.Maui.Controls.resources.dll => 0x3b0d4bc6 => 23
	i32 992768348, ; 75: System.Collections.dll => 0x3b2c715c => 124
	i32 994442037, ; 76: System.IO.FileSystem => 0x3b45fb35 => 141
	i32 1012816738, ; 77: Xamarin.AndroidX.SavedState.dll => 0x3c5e5b62 => 110
	i32 1028951442, ; 78: Microsoft.Extensions.DependencyInjection.Abstractions => 0x3d548d92 => 62
	i32 1035644815, ; 79: Xamarin.AndroidX.AppCompat => 0x3dbaaf8f => 90
	i32 1043950537, ; 80: de\Microsoft.Maui.Controls.resources.dll => 0x3e396bc9 => 4
	i32 1044663988, ; 81: System.Linq.Expressions.dll => 0x3e444eb4 => 143
	i32 1052210849, ; 82: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x3eb776a1 => 102
	i32 1082857460, ; 83: System.ComponentModel.TypeConverter => 0x408b17f4 => 127
	i32 1084122840, ; 84: Xamarin.Kotlin.StdLib => 0x409e66d8 => 115
	i32 1098259244, ; 85: System => 0x41761b2c => 186
	i32 1108272742, ; 86: sv\Microsoft.Maui.Controls.resources.dll => 0x420ee666 => 26
	i32 1110309514, ; 87: Microsoft.Extensions.Hosting.Abstractions => 0x422dfa8a => 64
	i32 1112354281, ; 88: Microsoft.AspNetCore.Authentication.Abstractions => 0x424d2de9 => 42
	i32 1117529484, ; 89: pl\Microsoft.Maui.Controls.resources.dll => 0x429c258c => 20
	i32 1118262833, ; 90: ko\Microsoft.Maui.Controls.resources => 0x42a75631 => 16
	i32 1168523401, ; 91: pt\Microsoft.Maui.Controls.resources => 0x45a64089 => 22
	i32 1173126369, ; 92: Microsoft.Extensions.FileProviders.Abstractions.dll => 0x45ec7ce1 => 63
	i32 1178241025, ; 93: Xamarin.AndroidX.Navigation.Runtime.dll => 0x463a8801 => 107
	i32 1186231468, ; 94: Newtonsoft.Json.Bson.dll => 0x46b474ac => 81
	i32 1204575371, ; 95: Microsoft.Extensions.Caching.Memory.dll => 0x47cc5c8b => 58
	i32 1220193633, ; 96: Microsoft.Net.Http.Headers => 0x48baad61 => 78
	i32 1236289705, ; 97: Microsoft.AspNetCore.Hosting.Server.Abstractions => 0x49b048a9 => 49
	i32 1253011324, ; 98: Microsoft.Win32.Registry => 0x4aaf6f7c => 119
	i32 1260983243, ; 99: cs\Microsoft.Maui.Controls.resources => 0x4b2913cb => 2
	i32 1269851834, ; 100: BouncyCastle.Crypto => 0x4bb066ba => 82
	i32 1293217323, ; 101: Xamarin.AndroidX.DrawerLayout.dll => 0x4d14ee2b => 98
	i32 1308624726, ; 102: hr\Microsoft.Maui.Controls.resources.dll => 0x4e000756 => 11
	i32 1309188875, ; 103: System.Private.DataContractSerialization => 0x4e08a30b => 152
	i32 1324164729, ; 104: System.Linq => 0x4eed2679 => 144
	i32 1336711579, ; 105: zh-HK\Microsoft.Maui.Controls.resources.dll => 0x4fac999b => 31
	i32 1361332090, ; 106: DaliApp => 0x5124477a => 117
	i32 1364015309, ; 107: System.IO => 0x514d38cd => 142
	i32 1373134921, ; 108: zh-Hans\Microsoft.Maui.Controls.resources => 0x51d86049 => 32
	i32 1376866003, ; 109: Xamarin.AndroidX.SavedState => 0x52114ed3 => 110
	i32 1379779777, ; 110: System.Resources.ResourceManager => 0x523dc4c1 => 159
	i32 1406073936, ; 111: Xamarin.AndroidX.CoordinatorLayout => 0x53cefc50 => 94
	i32 1408764838, ; 112: System.Runtime.Serialization.Formatters.dll => 0x53f80ba6 => 164
	i32 1430672901, ; 113: ar\Microsoft.Maui.Controls.resources => 0x55465605 => 0
	i32 1441421556, ; 114: jose-jwt.dll => 0x55ea58f4 => 39
	i32 1452070440, ; 115: System.Formats.Asn1.dll => 0x568cd628 => 136
	i32 1453312822, ; 116: System.Diagnostics.Tools.dll => 0x569fcb36 => 132
	i32 1457743152, ; 117: System.Runtime.Extensions.dll => 0x56e36530 => 160
	i32 1460893475, ; 118: System.IdentityModel.Tokens.Jwt => 0x57137723 => 87
	i32 1461004990, ; 119: es\Microsoft.Maui.Controls.resources => 0x57152abe => 6
	i32 1462112819, ; 120: System.IO.Compression.dll => 0x57261233 => 139
	i32 1469204771, ; 121: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x57924923 => 91
	i32 1470490898, ; 122: Microsoft.Extensions.Primitives => 0x57a5e912 => 69
	i32 1480492111, ; 123: System.IO.Compression.Brotli.dll => 0x583e844f => 138
	i32 1526286932, ; 124: vi\Microsoft.Maui.Controls.resources.dll => 0x5af94a54 => 30
	i32 1543031311, ; 125: System.Text.RegularExpressions.dll => 0x5bf8ca0f => 178
	i32 1550322496, ; 126: System.Reflection.Extensions.dll => 0x5c680b40 => 156
	i32 1565862583, ; 127: System.IO.FileSystem.Primitives => 0x5d552ab7 => 140
	i32 1596753216, ; 128: BouncyCastle.Crypto.dll => 0x5f2c8540 => 82
	i32 1622152042, ; 129: Xamarin.AndroidX.Loader.dll => 0x60b0136a => 104
	i32 1622358360, ; 130: System.Dynamic.Runtime => 0x60b33958 => 135
	i32 1624863272, ; 131: Xamarin.AndroidX.ViewPager2 => 0x60d97228 => 113
	i32 1636350590, ; 132: Xamarin.AndroidX.CursorAdapter => 0x6188ba7e => 96
	i32 1639515021, ; 133: System.Net.Http.dll => 0x61b9038d => 146
	i32 1639986890, ; 134: System.Text.RegularExpressions => 0x61c036ca => 178
	i32 1641389582, ; 135: System.ComponentModel.EventBasedAsync.dll => 0x61d59e0e => 125
	i32 1657153582, ; 136: System.Runtime => 0x62c6282e => 166
	i32 1658251792, ; 137: Xamarin.Google.Android.Material.dll => 0x62d6ea10 => 114
	i32 1677501392, ; 138: System.Net.Primitives.dll => 0x63fca3d0 => 147
	i32 1678508291, ; 139: System.Net.WebSockets => 0x640c0103 => 149
	i32 1679769178, ; 140: System.Security.Cryptography => 0x641f3e5a => 172
	i32 1701541528, ; 141: System.Diagnostics.Debug.dll => 0x656b7698 => 130
	i32 1726116996, ; 142: System.Reflection.dll => 0x66e27484 => 158
	i32 1729485958, ; 143: Xamarin.AndroidX.CardView.dll => 0x6715dc86 => 92
	i32 1743415430, ; 144: ca\Microsoft.Maui.Controls.resources => 0x67ea6886 => 1
	i32 1763938596, ; 145: System.Diagnostics.TraceSource.dll => 0x69239124 => 133
	i32 1765942094, ; 146: System.Reflection.Extensions => 0x6942234e => 156
	i32 1766324549, ; 147: Xamarin.AndroidX.SwipeRefreshLayout => 0x6947f945 => 111
	i32 1770582343, ; 148: Microsoft.Extensions.Logging.dll => 0x6988f147 => 65
	i32 1780572499, ; 149: Mono.Android.Runtime.dll => 0x6a216153 => 191
	i32 1782862114, ; 150: ms\Microsoft.Maui.Controls.resources => 0x6a445122 => 17
	i32 1788241197, ; 151: Xamarin.AndroidX.Fragment => 0x6a96652d => 99
	i32 1791755720, ; 152: Microsoft.AspNetCore.Authentication.dll => 0x6acc05c8 => 41
	i32 1793755602, ; 153: he\Microsoft.Maui.Controls.resources => 0x6aea89d2 => 9
	i32 1808609942, ; 154: Xamarin.AndroidX.Loader => 0x6bcd3296 => 104
	i32 1813058853, ; 155: Xamarin.Kotlin.StdLib.dll => 0x6c111525 => 115
	i32 1813201214, ; 156: Xamarin.Google.Android.Material => 0x6c13413e => 114
	i32 1818569960, ; 157: Xamarin.AndroidX.Navigation.UI.dll => 0x6c652ce8 => 108
	i32 1819327070, ; 158: Microsoft.AspNetCore.Http.Features.dll => 0x6c70ba5e => 53
	i32 1820883333, ; 159: Microsoft.AspNetCore.Cryptography.Internal.dll => 0x6c887985 => 45
	i32 1824175904, ; 160: System.Text.Encoding.Extensions => 0x6cbab720 => 175
	i32 1824722060, ; 161: System.Runtime.Serialization.Formatters => 0x6cc30c8c => 164
	i32 1828688058, ; 162: Microsoft.Extensions.Logging.Abstractions.dll => 0x6cff90ba => 66
	i32 1853025655, ; 163: sv\Microsoft.Maui.Controls.resources => 0x6e72ed77 => 26
	i32 1858542181, ; 164: System.Linq.Expressions => 0x6ec71a65 => 143
	i32 1870277092, ; 165: System.Reflection.Primitives => 0x6f7a29e4 => 157
	i32 1875935024, ; 166: fr\Microsoft.Maui.Controls.resources => 0x6fd07f30 => 8
	i32 1893218855, ; 167: cs\Microsoft.Maui.Controls.resources.dll => 0x70d83a27 => 2
	i32 1900610850, ; 168: System.Resources.ResourceManager.dll => 0x71490522 => 159
	i32 1910275211, ; 169: System.Collections.NonGeneric.dll => 0x71dc7c8b => 122
	i32 1928288591, ; 170: Microsoft.AspNetCore.Http.Abstractions => 0x72ef594f => 51
	i32 1939592360, ; 171: System.Private.Xml.Linq => 0x739bd4a8 => 154
	i32 1953182387, ; 172: id\Microsoft.Maui.Controls.resources.dll => 0x746b32b3 => 13
	i32 1953680223, ; 173: Microsoft.AspNetCore.DataProtection.Abstractions => 0x7472cb5f => 47
	i32 1968388702, ; 174: Microsoft.Extensions.Configuration.dll => 0x75533a5e => 59
	i32 1986222447, ; 175: Microsoft.IdentityModel.Tokens.dll => 0x7663596f => 72
	i32 2003115576, ; 176: el\Microsoft.Maui.Controls.resources => 0x77651e38 => 5
	i32 2011961780, ; 177: System.Buffers.dll => 0x77ec19b4 => 120
	i32 2019465201, ; 178: Xamarin.AndroidX.Lifecycle.ViewModel => 0x785e97f1 => 102
	i32 2045470958, ; 179: System.Private.Xml => 0x79eb68ee => 155
	i32 2055257422, ; 180: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x7a80bd4e => 101
	i32 2066184531, ; 181: de\Microsoft.Maui.Controls.resources => 0x7b277953 => 4
	i32 2069514766, ; 182: Newtonsoft.Json.Bson => 0x7b5a4a0e => 81
	i32 2070888862, ; 183: System.Diagnostics.TraceSource => 0x7b6f419e => 133
	i32 2075706075, ; 184: Microsoft.AspNetCore.Http.Abstractions.dll => 0x7bb8c2db => 51
	i32 2076659885, ; 185: Microsoft.Extensions.WebEncoders => 0x7bc750ad => 70
	i32 2079903147, ; 186: System.Runtime.dll => 0x7bf8cdab => 166
	i32 2085039813, ; 187: System.Security.Cryptography.Xml.dll => 0x7c472ec5 => 88
	i32 2090596640, ; 188: System.Numerics.Vectors => 0x7c9bf920 => 150
	i32 2092919810, ; 189: System.ServiceModel.dll => 0x7cbf6c02 => 79
	i32 2127167465, ; 190: System.Console => 0x7ec9ffe9 => 129
	i32 2142473426, ; 191: System.Collections.Specialized => 0x7fb38cd2 => 123
	i32 2159891885, ; 192: Microsoft.Maui => 0x80bd55ad => 75
	i32 2169148018, ; 193: hu\Microsoft.Maui.Controls.resources => 0x814a9272 => 12
	i32 2181898931, ; 194: Microsoft.Extensions.Options.dll => 0x820d22b3 => 68
	i32 2192057212, ; 195: Microsoft.Extensions.Logging.Abstractions => 0x82a8237c => 66
	i32 2193016926, ; 196: System.ObjectModel.dll => 0x82b6c85e => 151
	i32 2201107256, ; 197: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x83323b38 => 116
	i32 2201231467, ; 198: System.Net.Http => 0x8334206b => 146
	i32 2204417087, ; 199: Microsoft.Extensions.ObjectPool => 0x8364bc3f => 67
	i32 2207618523, ; 200: it\Microsoft.Maui.Controls.resources => 0x839595db => 14
	i32 2216717168, ; 201: Firebase.Auth.dll => 0x84206b70 => 35
	i32 2242871324, ; 202: Microsoft.AspNetCore.Http.dll => 0x85af801c => 50
	i32 2266799131, ; 203: Microsoft.Extensions.Configuration.Abstractions => 0x871c9c1b => 60
	i32 2268744777, ; 204: Firebase.Database.dll => 0x873a4c49 => 36
	i32 2279755925, ; 205: Xamarin.AndroidX.RecyclerView.dll => 0x87e25095 => 109
	i32 2285293097, ; 206: Microsoft.AspNetCore.Mvc.Abstractions => 0x8836ce29 => 54
	i32 2291847450, ; 207: Microsoft.AspNetCore.DataProtection.dll => 0x889ad11a => 46
	i32 2292630417, ; 208: System.Reactive.PlatformServices.dll => 0x88a6c391 => 86
	i32 2303054758, ; 209: System.Reactive.Interfaces.dll => 0x8945d3a6 => 84
	i32 2303942373, ; 210: nb\Microsoft.Maui.Controls.resources => 0x89535ee5 => 18
	i32 2305521784, ; 211: System.Private.CoreLib.dll => 0x896b7878 => 189
	i32 2321784778, ; 212: Microsoft.AspNetCore.Mvc.Abstractions.dll => 0x8a639fca => 54
	i32 2353062107, ; 213: System.Net.Primitives => 0x8c40e0db => 147
	i32 2366048013, ; 214: hu\Microsoft.Maui.Controls.resources.dll => 0x8d07070d => 12
	i32 2368005991, ; 215: System.Xml.ReaderWriter.dll => 0x8d24e767 => 183
	i32 2369706906, ; 216: Microsoft.IdentityModel.Logging => 0x8d3edb9a => 71
	i32 2371007202, ; 217: Microsoft.Extensions.Configuration => 0x8d52b2e2 => 59
	i32 2383496789, ; 218: System.Security.Principal.Windows.dll => 0x8e114655 => 173
	i32 2392818924, ; 219: System.Net.Http.Formatting.dll => 0x8e9f84ec => 40
	i32 2395872292, ; 220: id\Microsoft.Maui.Controls.resources => 0x8ece1c24 => 13
	i32 2427813419, ; 221: hi\Microsoft.Maui.Controls.resources => 0x90b57e2b => 10
	i32 2435356389, ; 222: System.Console.dll => 0x912896e5 => 129
	i32 2454642406, ; 223: System.Text.Encoding.dll => 0x924edee6 => 176
	i32 2458592288, ; 224: Microsoft.AspNetCore.Authentication.Core => 0x928b2420 => 43
	i32 2471841756, ; 225: netstandard.dll => 0x93554fdc => 188
	i32 2475788418, ; 226: Java.Interop.dll => 0x93918882 => 190
	i32 2480646305, ; 227: Microsoft.Maui.Controls => 0x93dba8a1 => 73
	i32 2483903535, ; 228: System.ComponentModel.EventBasedAsync => 0x940d5c2f => 125
	i32 2503351294, ; 229: ko\Microsoft.Maui.Controls.resources.dll => 0x95361bfe => 16
	i32 2530480918, ; 230: FirebaseAuth => 0x96d41316 => 37
	i32 2537015816, ; 231: Microsoft.AspNetCore.Authorization => 0x9737ca08 => 44
	i32 2550873716, ; 232: hr\Microsoft.Maui.Controls.resources => 0x980b3e74 => 11
	i32 2562349572, ; 233: Microsoft.CSharp => 0x98ba5a04 => 118
	i32 2570120770, ; 234: System.Text.Encodings.Web => 0x9930ee42 => 177
	i32 2576534780, ; 235: ja\Microsoft.Maui.Controls.resources.dll => 0x9992ccfc => 15
	i32 2585220780, ; 236: System.Text.Encoding.Extensions.dll => 0x9a1756ac => 175
	i32 2592341985, ; 237: Microsoft.Extensions.FileProviders.Abstractions => 0x9a83ffe1 => 63
	i32 2593268061, ; 238: Microsoft.AspNetCore.Routing.Abstractions.dll => 0x9a92215d => 55
	i32 2593496499, ; 239: pl\Microsoft.Maui.Controls.resources => 0x9a959db3 => 20
	i32 2594125473, ; 240: Microsoft.AspNetCore.Hosting.Abstractions => 0x9a9f36a1 => 48
	i32 2605712449, ; 241: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x9b500441 => 116
	i32 2617129537, ; 242: System.Private.Xml.dll => 0x9bfe3a41 => 155
	i32 2620871830, ; 243: Xamarin.AndroidX.CursorAdapter.dll => 0x9c375496 => 96
	i32 2626831493, ; 244: ja\Microsoft.Maui.Controls.resources => 0x9c924485 => 15
	i32 2633959305, ; 245: Microsoft.AspNetCore.Http.Extensions.dll => 0x9cff0789 => 52
	i32 2640290731, ; 246: Microsoft.IdentityModel.Logging.dll => 0x9d5fa3ab => 71
	i32 2663698177, ; 247: System.Runtime.Loader => 0x9ec4cf01 => 162
	i32 2664396074, ; 248: System.Xml.XDocument.dll => 0x9ecf752a => 184
	i32 2693849962, ; 249: System.IO.dll => 0xa090e36a => 142
	i32 2715334215, ; 250: System.Threading.Tasks.dll => 0xa1d8b647 => 179
	i32 2717744543, ; 251: System.Security.Claims => 0xa1fd7d9f => 167
	i32 2719963679, ; 252: System.Security.Cryptography.Cng.dll => 0xa21f5a1f => 169
	i32 2724373263, ; 253: System.Runtime.Numerics.dll => 0xa262a30f => 163
	i32 2732626843, ; 254: Xamarin.AndroidX.Activity => 0xa2e0939b => 89
	i32 2735631878, ; 255: Microsoft.AspNetCore.Authorization.dll => 0xa30e6e06 => 44
	i32 2737747696, ; 256: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0xa32eb6f0 => 91
	i32 2740698338, ; 257: ca\Microsoft.Maui.Controls.resources.dll => 0xa35bbce2 => 1
	i32 2752995522, ; 258: pt-BR\Microsoft.Maui.Controls.resources => 0xa41760c2 => 21
	i32 2758225723, ; 259: Microsoft.Maui.Controls.Xaml => 0xa4672f3b => 74
	i32 2764765095, ; 260: Microsoft.Maui.dll => 0xa4caf7a7 => 75
	i32 2778768386, ; 261: Xamarin.AndroidX.ViewPager.dll => 0xa5a0a402 => 112
	i32 2785988530, ; 262: th\Microsoft.Maui.Controls.resources => 0xa60ecfb2 => 27
	i32 2801831435, ; 263: Microsoft.Maui.Graphics => 0xa7008e0b => 77
	i32 2810250172, ; 264: Xamarin.AndroidX.CoordinatorLayout.dll => 0xa78103bc => 94
	i32 2824502124, ; 265: System.Xml.XmlDocument => 0xa85a7b6c => 185
	i32 2850549256, ; 266: Microsoft.AspNetCore.Http.Features => 0xa9e7ee08 => 53
	i32 2853208004, ; 267: Xamarin.AndroidX.ViewPager => 0xaa107fc4 => 112
	i32 2861189240, ; 268: Microsoft.Maui.Essentials => 0xaa8a4878 => 76
	i32 2900621748, ; 269: System.Dynamic.Runtime.dll => 0xace3f9b4 => 135
	i32 2901442782, ; 270: System.Reflection => 0xacf080de => 158
	i32 2905242038, ; 271: mscorlib.dll => 0xad2a79b6 => 187
	i32 2909740682, ; 272: System.Private.CoreLib => 0xad6f1e8a => 189
	i32 2916838712, ; 273: Xamarin.AndroidX.ViewPager2.dll => 0xaddb6d38 => 113
	i32 2919462931, ; 274: System.Numerics.Vectors.dll => 0xae037813 => 150
	i32 2921417940, ; 275: System.Security.Cryptography.Xml => 0xae214cd4 => 88
	i32 2930358886, ; 276: Microsoft.AspNetCore.DataProtection.Abstractions.dll => 0xaea9ba66 => 47
	i32 2959614098, ; 277: System.ComponentModel.dll => 0xb0682092 => 128
	i32 2968338931, ; 278: System.Security.Principal.Windows => 0xb0ed41f3 => 173
	i32 2972252294, ; 279: System.Security.Cryptography.Algorithms.dll => 0xb128f886 => 168
	i32 2978368250, ; 280: Microsoft.AspNetCore.Hosting.Abstractions.dll => 0xb1864afa => 48
	i32 2978675010, ; 281: Xamarin.AndroidX.DrawerLayout => 0xb18af942 => 98
	i32 2996646946, ; 282: Microsoft.AspNetCore.Http => 0xb29d3422 => 50
	i32 3033331042, ; 283: Microsoft.AspNetCore.Authentication.Core.dll => 0xb4ccf562 => 43
	i32 3036999524, ; 284: Microsoft.AspNetCore.Http.Extensions => 0xb504ef64 => 52
	i32 3038032645, ; 285: _Microsoft.Android.Resource.Designer.dll => 0xb514b305 => 34
	i32 3053864966, ; 286: fi\Microsoft.Maui.Controls.resources.dll => 0xb6064806 => 7
	i32 3057625584, ; 287: Xamarin.AndroidX.Navigation.Common => 0xb63fa9f0 => 105
	i32 3059408633, ; 288: Mono.Android.Runtime => 0xb65adef9 => 191
	i32 3059793426, ; 289: System.ComponentModel.Primitives => 0xb660be12 => 126
	i32 3069363400, ; 290: Microsoft.Extensions.Caching.Abstractions.dll => 0xb6f2c4c8 => 57
	i32 3075834255, ; 291: System.Threading.Tasks => 0xb755818f => 179
	i32 3084678329, ; 292: Microsoft.IdentityModel.Tokens => 0xb7dc74b9 => 72
	i32 3090735792, ; 293: System.Security.Cryptography.X509Certificates.dll => 0xb838e2b0 => 171
	i32 3093090641, ; 294: Microsoft.Extensions.WebEncoders.dll => 0xb85cd151 => 70
	i32 3099732863, ; 295: System.Security.Claims.dll => 0xb8c22b7f => 167
	i32 3103600923, ; 296: System.Formats.Asn1 => 0xb8fd311b => 136
	i32 3113762169, ; 297: Microsoft.AspNetCore.Routing.Abstractions => 0xb9983d79 => 55
	i32 3147165239, ; 298: System.Diagnostics.Tracing.dll => 0xbb95ee37 => 134
	i32 3155681111, ; 299: Microsoft.AspNetCore.DataProtection => 0xbc17df57 => 46
	i32 3159123045, ; 300: System.Reflection.Primitives.dll => 0xbc4c6465 => 157
	i32 3178803400, ; 301: Xamarin.AndroidX.Navigation.Fragment.dll => 0xbd78b0c8 => 106
	i32 3195844289, ; 302: Microsoft.Extensions.Caching.Abstractions => 0xbe7cb6c1 => 57
	i32 3209718065, ; 303: System.Xml.XmlDocument.dll => 0xbf506931 => 185
	i32 3220365878, ; 304: System.Threading => 0xbff2e236 => 181
	i32 3258312781, ; 305: Xamarin.AndroidX.CardView => 0xc235e84d => 92
	i32 3279906254, ; 306: Microsoft.Win32.Registry.dll => 0xc37f65ce => 119
	i32 3282591531, ; 307: System.Reactive.Interfaces => 0xc3a85f2b => 84
	i32 3299363146, ; 308: System.Text.Encoding => 0xc4a8494a => 176
	i32 3300173928, ; 309: System.Reactive.Core => 0xc4b4a868 => 83
	i32 3300764913, ; 310: Microsoft.AspNetCore.WebUtilities => 0xc4bdacf1 => 56
	i32 3305363605, ; 311: fi\Microsoft.Maui.Controls.resources => 0xc503d895 => 7
	i32 3316684772, ; 312: System.Net.Requests.dll => 0xc5b097e4 => 148
	i32 3317135071, ; 313: Xamarin.AndroidX.CustomView.dll => 0xc5b776df => 97
	i32 3346324047, ; 314: Xamarin.AndroidX.Navigation.Runtime => 0xc774da4f => 107
	i32 3357674450, ; 315: ru\Microsoft.Maui.Controls.resources => 0xc8220bd2 => 24
	i32 3362522851, ; 316: Xamarin.AndroidX.Core => 0xc86c06e3 => 95
	i32 3366347497, ; 317: Java.Interop => 0xc8a662e9 => 190
	i32 3374999561, ; 318: Xamarin.AndroidX.RecyclerView => 0xc92a6809 => 109
	i32 3381016424, ; 319: da\Microsoft.Maui.Controls.resources => 0xc9863768 => 3
	i32 3425410982, ; 320: System.Reactive.Core.dll => 0xcc2b9fa6 => 83
	i32 3428513518, ; 321: Microsoft.Extensions.DependencyInjection.dll => 0xcc5af6ee => 61
	i32 3430777524, ; 322: netstandard => 0xcc7d82b4 => 188
	i32 3458724246, ; 323: pt\Microsoft.Maui.Controls.resources.dll => 0xce27f196 => 22
	i32 3471940407, ; 324: System.ComponentModel.TypeConverter.dll => 0xcef19b37 => 127
	i32 3476120550, ; 325: Mono.Android => 0xcf3163e6 => 192
	i32 3484440000, ; 326: ro\Microsoft.Maui.Controls.resources => 0xcfb055c0 => 23
	i32 3509114376, ; 327: System.Xml.Linq => 0xd128d608 => 182
	i32 3580758918, ; 328: zh-HK\Microsoft.Maui.Controls.resources => 0xd56e0b86 => 31
	i32 3592228221, ; 329: zh-Hant\Microsoft.Maui.Controls.resources.dll => 0xd61d0d7d => 33
	i32 3598349058, ; 330: Firebase.Database => 0xd67a7302 => 36
	i32 3608519521, ; 331: System.Linq.dll => 0xd715a361 => 144
	i32 3638274909, ; 332: System.IO.FileSystem.Primitives.dll => 0xd8dbab5d => 140
	i32 3641597786, ; 333: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0xd90e5f5a => 101
	i32 3643446276, ; 334: tr\Microsoft.Maui.Controls.resources => 0xd92a9404 => 28
	i32 3643854240, ; 335: Xamarin.AndroidX.Navigation.Fragment => 0xd930cda0 => 106
	i32 3655481159, ; 336: Firebase.Storage => 0xd9e23747 => 38
	i32 3657292374, ; 337: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd9fdda56 => 60
	i32 3672681054, ; 338: Mono.Android.dll => 0xdae8aa5e => 192
	i32 3724971120, ; 339: Xamarin.AndroidX.Navigation.Common.dll => 0xde068c70 => 105
	i32 3748608112, ; 340: System.Diagnostics.DiagnosticSource => 0xdf6f3870 => 131
	i32 3751619990, ; 341: da\Microsoft.Maui.Controls.resources.dll => 0xdf9d2d96 => 3
	i32 3760520151, ; 342: System.Reactive.Linq.dll => 0xe024fbd7 => 85
	i32 3765508441, ; 343: Microsoft.Extensions.ObjectPool.dll => 0xe0711959 => 67
	i32 3786282454, ; 344: Xamarin.AndroidX.Collection => 0xe1ae15d6 => 93
	i32 3792276235, ; 345: System.Collections.NonGeneric => 0xe2098b0b => 122
	i32 3802395368, ; 346: System.Collections.Specialized.dll => 0xe2a3f2e8 => 123
	i32 3823082795, ; 347: System.Security.Cryptography.dll => 0xe3df9d2b => 172
	i32 3835113687, ; 348: System.Reactive.PlatformServices => 0xe49730d7 => 86
	i32 3841636137, ; 349: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xe4fab729 => 62
	i32 3849253459, ; 350: System.Runtime.InteropServices.dll => 0xe56ef253 => 161
	i32 3873536506, ; 351: System.Security.Principal => 0xe6e179fa => 174
	i32 3896106733, ; 352: System.Collections.Concurrent.dll => 0xe839deed => 121
	i32 3896760992, ; 353: Xamarin.AndroidX.Core.dll => 0xe843daa0 => 95
	i32 3920221145, ; 354: nl\Microsoft.Maui.Controls.resources.dll => 0xe9a9d3d9 => 19
	i32 3928044579, ; 355: System.Xml.ReaderWriter => 0xea213423 => 183
	i32 3929187773, ; 356: Firebase.Storage.dll => 0xea32a5bd => 38
	i32 3930554604, ; 357: System.Security.Principal.dll => 0xea4780ec => 174
	i32 3931092270, ; 358: Xamarin.AndroidX.Navigation.UI => 0xea4fb52e => 108
	i32 3955647286, ; 359: Xamarin.AndroidX.AppCompat.dll => 0xebc66336 => 90
	i32 4024013275, ; 360: Firebase.Auth => 0xefd991db => 35
	i32 4025784931, ; 361: System.Memory => 0xeff49a63 => 145
	i32 4044155772, ; 362: Microsoft.Net.Http.Headers.dll => 0xf10ceb7c => 78
	i32 4046471985, ; 363: Microsoft.Maui.Controls.Xaml.dll => 0xf1304331 => 74
	i32 4068434129, ; 364: System.Private.Xml.Linq.dll => 0xf27f60d1 => 154
	i32 4073602200, ; 365: System.Threading.dll => 0xf2ce3c98 => 181
	i32 4078967171, ; 366: Microsoft.Extensions.Hosting.Abstractions.dll => 0xf3201983 => 64
	i32 4091086043, ; 367: el\Microsoft.Maui.Controls.resources.dll => 0xf3d904db => 5
	i32 4094352644, ; 368: Microsoft.Maui.Essentials.dll => 0xf40add04 => 76
	i32 4100113165, ; 369: System.Private.Uri => 0xf462c30d => 153
	i32 4101842092, ; 370: Microsoft.Extensions.Caching.Memory => 0xf47d24ac => 58
	i32 4103439459, ; 371: uk\Microsoft.Maui.Controls.resources.dll => 0xf4958463 => 29
	i32 4118552436, ; 372: Microsoft.AspNetCore.Authentication => 0xf57c1f74 => 41
	i32 4126470640, ; 373: Microsoft.Extensions.DependencyInjection => 0xf5f4f1f0 => 61
	i32 4131741489, ; 374: System.Net.Http.Formatting => 0xf6455f31 => 40
	i32 4150914736, ; 375: uk\Microsoft.Maui.Controls.resources => 0xf769eeb0 => 29
	i32 4181436372, ; 376: System.Runtime.Serialization.Primitives => 0xf93ba7d4 => 165
	i32 4182413190, ; 377: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0xf94a8f86 => 103
	i32 4213026141, ; 378: System.Diagnostics.DiagnosticSource.dll => 0xfb1dad5d => 131
	i32 4226117152, ; 379: jose-jwt => 0xfbe56e20 => 39
	i32 4249188766, ; 380: nb\Microsoft.Maui.Controls.resources.dll => 0xfd45799e => 18
	i32 4260525087, ; 381: System.Buffers => 0xfdf2741f => 120
	i32 4263231520, ; 382: System.IdentityModel.Tokens.Jwt.dll => 0xfe1bc020 => 87
	i32 4271975918, ; 383: Microsoft.Maui.Controls.dll => 0xfea12dee => 73
	i32 4274976490, ; 384: System.Runtime.Numerics => 0xfecef6ea => 163
	i32 4292120959 ; 385: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xffd4917f => 103
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [386 x i32] [
	i32 0, ; 0
	i32 80, ; 1
	i32 149, ; 2
	i32 9, ; 3
	i32 180, ; 4
	i32 33, ; 5
	i32 170, ; 6
	i32 77, ; 7
	i32 45, ; 8
	i32 17, ; 9
	i32 161, ; 10
	i32 32, ; 11
	i32 25, ; 12
	i32 170, ; 13
	i32 93, ; 14
	i32 56, ; 15
	i32 111, ; 16
	i32 128, ; 17
	i32 130, ; 18
	i32 118, ; 19
	i32 137, ; 20
	i32 42, ; 21
	i32 30, ; 22
	i32 89, ; 23
	i32 8, ; 24
	i32 100, ; 25
	i32 180, ; 26
	i32 145, ; 27
	i32 34, ; 28
	i32 28, ; 29
	i32 124, ; 30
	i32 99, ; 31
	i32 171, ; 32
	i32 165, ; 33
	i32 187, ; 34
	i32 186, ; 35
	i32 6, ; 36
	i32 49, ; 37
	i32 151, ; 38
	i32 69, ; 39
	i32 27, ; 40
	i32 65, ; 41
	i32 141, ; 42
	i32 160, ; 43
	i32 79, ; 44
	i32 169, ; 45
	i32 37, ; 46
	i32 168, ; 47
	i32 97, ; 48
	i32 19, ; 49
	i32 177, ; 50
	i32 121, ; 51
	i32 182, ; 52
	i32 162, ; 53
	i32 148, ; 54
	i32 139, ; 55
	i32 25, ; 56
	i32 68, ; 57
	i32 153, ; 58
	i32 138, ; 59
	i32 85, ; 60
	i32 10, ; 61
	i32 137, ; 62
	i32 24, ; 63
	i32 117, ; 64
	i32 126, ; 65
	i32 21, ; 66
	i32 80, ; 67
	i32 14, ; 68
	i32 100, ; 69
	i32 134, ; 70
	i32 184, ; 71
	i32 152, ; 72
	i32 132, ; 73
	i32 23, ; 74
	i32 124, ; 75
	i32 141, ; 76
	i32 110, ; 77
	i32 62, ; 78
	i32 90, ; 79
	i32 4, ; 80
	i32 143, ; 81
	i32 102, ; 82
	i32 127, ; 83
	i32 115, ; 84
	i32 186, ; 85
	i32 26, ; 86
	i32 64, ; 87
	i32 42, ; 88
	i32 20, ; 89
	i32 16, ; 90
	i32 22, ; 91
	i32 63, ; 92
	i32 107, ; 93
	i32 81, ; 94
	i32 58, ; 95
	i32 78, ; 96
	i32 49, ; 97
	i32 119, ; 98
	i32 2, ; 99
	i32 82, ; 100
	i32 98, ; 101
	i32 11, ; 102
	i32 152, ; 103
	i32 144, ; 104
	i32 31, ; 105
	i32 117, ; 106
	i32 142, ; 107
	i32 32, ; 108
	i32 110, ; 109
	i32 159, ; 110
	i32 94, ; 111
	i32 164, ; 112
	i32 0, ; 113
	i32 39, ; 114
	i32 136, ; 115
	i32 132, ; 116
	i32 160, ; 117
	i32 87, ; 118
	i32 6, ; 119
	i32 139, ; 120
	i32 91, ; 121
	i32 69, ; 122
	i32 138, ; 123
	i32 30, ; 124
	i32 178, ; 125
	i32 156, ; 126
	i32 140, ; 127
	i32 82, ; 128
	i32 104, ; 129
	i32 135, ; 130
	i32 113, ; 131
	i32 96, ; 132
	i32 146, ; 133
	i32 178, ; 134
	i32 125, ; 135
	i32 166, ; 136
	i32 114, ; 137
	i32 147, ; 138
	i32 149, ; 139
	i32 172, ; 140
	i32 130, ; 141
	i32 158, ; 142
	i32 92, ; 143
	i32 1, ; 144
	i32 133, ; 145
	i32 156, ; 146
	i32 111, ; 147
	i32 65, ; 148
	i32 191, ; 149
	i32 17, ; 150
	i32 99, ; 151
	i32 41, ; 152
	i32 9, ; 153
	i32 104, ; 154
	i32 115, ; 155
	i32 114, ; 156
	i32 108, ; 157
	i32 53, ; 158
	i32 45, ; 159
	i32 175, ; 160
	i32 164, ; 161
	i32 66, ; 162
	i32 26, ; 163
	i32 143, ; 164
	i32 157, ; 165
	i32 8, ; 166
	i32 2, ; 167
	i32 159, ; 168
	i32 122, ; 169
	i32 51, ; 170
	i32 154, ; 171
	i32 13, ; 172
	i32 47, ; 173
	i32 59, ; 174
	i32 72, ; 175
	i32 5, ; 176
	i32 120, ; 177
	i32 102, ; 178
	i32 155, ; 179
	i32 101, ; 180
	i32 4, ; 181
	i32 81, ; 182
	i32 133, ; 183
	i32 51, ; 184
	i32 70, ; 185
	i32 166, ; 186
	i32 88, ; 187
	i32 150, ; 188
	i32 79, ; 189
	i32 129, ; 190
	i32 123, ; 191
	i32 75, ; 192
	i32 12, ; 193
	i32 68, ; 194
	i32 66, ; 195
	i32 151, ; 196
	i32 116, ; 197
	i32 146, ; 198
	i32 67, ; 199
	i32 14, ; 200
	i32 35, ; 201
	i32 50, ; 202
	i32 60, ; 203
	i32 36, ; 204
	i32 109, ; 205
	i32 54, ; 206
	i32 46, ; 207
	i32 86, ; 208
	i32 84, ; 209
	i32 18, ; 210
	i32 189, ; 211
	i32 54, ; 212
	i32 147, ; 213
	i32 12, ; 214
	i32 183, ; 215
	i32 71, ; 216
	i32 59, ; 217
	i32 173, ; 218
	i32 40, ; 219
	i32 13, ; 220
	i32 10, ; 221
	i32 129, ; 222
	i32 176, ; 223
	i32 43, ; 224
	i32 188, ; 225
	i32 190, ; 226
	i32 73, ; 227
	i32 125, ; 228
	i32 16, ; 229
	i32 37, ; 230
	i32 44, ; 231
	i32 11, ; 232
	i32 118, ; 233
	i32 177, ; 234
	i32 15, ; 235
	i32 175, ; 236
	i32 63, ; 237
	i32 55, ; 238
	i32 20, ; 239
	i32 48, ; 240
	i32 116, ; 241
	i32 155, ; 242
	i32 96, ; 243
	i32 15, ; 244
	i32 52, ; 245
	i32 71, ; 246
	i32 162, ; 247
	i32 184, ; 248
	i32 142, ; 249
	i32 179, ; 250
	i32 167, ; 251
	i32 169, ; 252
	i32 163, ; 253
	i32 89, ; 254
	i32 44, ; 255
	i32 91, ; 256
	i32 1, ; 257
	i32 21, ; 258
	i32 74, ; 259
	i32 75, ; 260
	i32 112, ; 261
	i32 27, ; 262
	i32 77, ; 263
	i32 94, ; 264
	i32 185, ; 265
	i32 53, ; 266
	i32 112, ; 267
	i32 76, ; 268
	i32 135, ; 269
	i32 158, ; 270
	i32 187, ; 271
	i32 189, ; 272
	i32 113, ; 273
	i32 150, ; 274
	i32 88, ; 275
	i32 47, ; 276
	i32 128, ; 277
	i32 173, ; 278
	i32 168, ; 279
	i32 48, ; 280
	i32 98, ; 281
	i32 50, ; 282
	i32 43, ; 283
	i32 52, ; 284
	i32 34, ; 285
	i32 7, ; 286
	i32 105, ; 287
	i32 191, ; 288
	i32 126, ; 289
	i32 57, ; 290
	i32 179, ; 291
	i32 72, ; 292
	i32 171, ; 293
	i32 70, ; 294
	i32 167, ; 295
	i32 136, ; 296
	i32 55, ; 297
	i32 134, ; 298
	i32 46, ; 299
	i32 157, ; 300
	i32 106, ; 301
	i32 57, ; 302
	i32 185, ; 303
	i32 181, ; 304
	i32 92, ; 305
	i32 119, ; 306
	i32 84, ; 307
	i32 176, ; 308
	i32 83, ; 309
	i32 56, ; 310
	i32 7, ; 311
	i32 148, ; 312
	i32 97, ; 313
	i32 107, ; 314
	i32 24, ; 315
	i32 95, ; 316
	i32 190, ; 317
	i32 109, ; 318
	i32 3, ; 319
	i32 83, ; 320
	i32 61, ; 321
	i32 188, ; 322
	i32 22, ; 323
	i32 127, ; 324
	i32 192, ; 325
	i32 23, ; 326
	i32 182, ; 327
	i32 31, ; 328
	i32 33, ; 329
	i32 36, ; 330
	i32 144, ; 331
	i32 140, ; 332
	i32 101, ; 333
	i32 28, ; 334
	i32 106, ; 335
	i32 38, ; 336
	i32 60, ; 337
	i32 192, ; 338
	i32 105, ; 339
	i32 131, ; 340
	i32 3, ; 341
	i32 85, ; 342
	i32 67, ; 343
	i32 93, ; 344
	i32 122, ; 345
	i32 123, ; 346
	i32 172, ; 347
	i32 86, ; 348
	i32 62, ; 349
	i32 161, ; 350
	i32 174, ; 351
	i32 121, ; 352
	i32 95, ; 353
	i32 19, ; 354
	i32 183, ; 355
	i32 38, ; 356
	i32 174, ; 357
	i32 108, ; 358
	i32 90, ; 359
	i32 35, ; 360
	i32 145, ; 361
	i32 78, ; 362
	i32 74, ; 363
	i32 154, ; 364
	i32 181, ; 365
	i32 64, ; 366
	i32 5, ; 367
	i32 76, ; 368
	i32 153, ; 369
	i32 58, ; 370
	i32 29, ; 371
	i32 41, ; 372
	i32 61, ; 373
	i32 40, ; 374
	i32 29, ; 375
	i32 165, ; 376
	i32 103, ; 377
	i32 131, ; 378
	i32 39, ; 379
	i32 18, ; 380
	i32 120, ; 381
	i32 87, ; 382
	i32 73, ; 383
	i32 163, ; 384
	i32 103 ; 385
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 4

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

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
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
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
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

; Metadata
!llvm.module.flags = !{!0, !1, !7}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.1xx @ af27162bee43b7fecdca59b4f67aa8c175cbc875"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"min_enum_size", i32 4}
