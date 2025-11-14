#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATXFIS.CH"
#INCLUDE "MATXDEF.CH" 

STATIC aCposSF3

/************************************************ FUNCOES DE CACHE DE DADOS ****************************************************
*																																				 *
*                     As 4 funcoes abaixo (Cache) NAO DEVERAO SER CHAMADAS por outros programas alem do MATXFIS.               *                         *
* 																				 																 *
********************************************************************************************************************************/

/*
³Fun‡…o    ³ GPEMxFIS  ³ Autor ³Demetrio F.de Los Rios³ Data ³20/09/2012³
³Descri‡…o ³ Retorna os Pontos de Entrada Existes                       ³
³          ³ Esta funcao foi criada apenas para NAO chamar a funcao     ³
³          ³ ExistBlock() a todo momento. Chamando ao entrar no MATXFIS ³
³          ³ Os PEs sao testados apartir do retorno da funcao que       ³
³          ³ alimenta a STATIC aPE                                      ³
*/
Function GPEMxFis()

Local aValidPE  := {}
Local nX     	:= 0
Local aPE  := {"M520SF3",;		 //	 01
				"M520SFT",;		 //	 02
				"MAAFRMM",;		 //	 03
				"MaCalcCOF",;	 //	 04                 	
				"MaCalcCSL",;	 //	 05
				"MACALCICMS",;	 //	 06
				"MaCalcPIS",;	 //	 07
				"MaCofDif",;	 //	 08
				"MaCOFVeic",;	 //	 09
				"MaCstPiCo",;	 //	 10
				"MAFISBIR",;	 //	 11
				"MAFISOBS",;	 //	 12
				"MAFISRASTRO",;	 //	 13
				"MAFISRUR",;	 //	 14
				"MaICMVeic",;	 //	 15
				"MaPISDif",;	 //	 16
				"MaPISVeic",;	 //	 17
				"MARATEIO",;	 //	 18
				"MAVLDIMP",;	 //	 19
				"MFISIMP",;		 //	 20
				"MTA920L",;		 //	 21
				"MXTOTIT",;		 //	 22
				"PAUTICMS",;	 //	 23
				"TM200ISS",;	 //	 24
				"VISUIMP",;		 //	 25
				"VLCODRET",;	 //	 26
				"XFCD2SFT",;	 //	 27
				"XFISLF",;		 //	 28
				"MACALIRRF",;	 //	 29
				"PE_MFISEXCE",;	 //	 30
				"MAZVSTDF",;	 	 // 31
				"MAEXCEFISC",;		//32
				"MACSOLICMS"}	// 33

/*  IMPORTANTE: TODA VEZ QUE CRIADO NOVO PONTO DE ENTRADA MATXFIS, DEVERA SER CRIADA A REFERENCIA NA MATXDEF
  E ADD DO PONTO DE ENTRADA NO ARRAY aParam DESTA FUNCAO OBRIGATORIAMENTE NA MESMA POSICAO(NUMERO) DO XDEF.CH */
For nX :=1 To Len(aPE)
	aAdd(aValidPE,ExistBlock(aPE[nX]) )
Next nX

Return aValidPE

/*
±±³Fun‡…o    ³ GParMxFIs ³ Autor ³Demetrio F.de Los Rios³ Data ³20/09/2012³±±
±±³Descri‡…o ³ Retorna os Parametros SX6 Utilizados na MATXFIS            ³±±
±±³          ³ Esta funcao foi criada apenas para NAO chamar as funcoes   ³±±
±±³          ³ GetNewPar() e SuperGetMV a todo momento.                   ³±±
±±³          ³ A Lista dos parametros utilizados sera armazenada na STATIC³±±
±±³          ³ aSX6 com seu conteudo e conteudo DEFAULT qdo nao existir³±±
*/
Function GParMxFis(cSX6FilAnt)

Local nX		:= 0
Local lCritArr	:= (cPaisLoc == "BRA")
Local aAllSX6	:= {}
Local aParam 	:= {	{"MV_1DUPNAT",""},;	//   01
						{"MV_2DUPNAT",""},; 	//	 02
						{"MV_ACMIRPF","1"	},;  	//	 03
						{"MV_ACMIRPJ","1"	},;  	// 	 04
						{"MV_ADIFECP",""},; 	//   05
						{"MV_AGENTE","   "},; 	//	 06
						{"MV_ALFECMG",""},; 	//	 07
						{"MV_ALINSB1",""},; 	//   08
						{"MV_ALIQFRE","AC07AL07AM07AP07BA07CE07DF07ES07GO07MA07MG12MS07MT07PA07PB07PE07PI07PR12RJ12RN07RO07RR07RS12SC12SE07SP12TO07"} ,; 	//   09
						{"MV_ALIQIRF",0},; 	//   10
						{"MV_ALIQISS",0},; 	//   11
						{"MV_ALQDFB1",""},; 	//   12
						{"MV_ALQIPM",0},; 	//   13
						{"MV_ALRN944",.F.},; 	//   14
						{"MV_ARQPROD","SB1"},; 	//   15
						{"MV_ARQPROP",.F.},; 	//   16
						{"MV_ASRN944",0},; 	//   17
						{"MV_AUTOISS",'{"","","",""}'},;	//   18
						{"MV_B1CALTR",""},; 	//   19
						{"MV_B1CPSST",""},; 	//   20
						{"MV_BASERET",""},; 	//   21
						{"MV_BICMCMP",.T.},; 	//   22
						{"MV_BX10925","2"},; 	//   23
						{"MV_CALCVEI",.F.},; 	//   24
						{"MV_CODREG",""},; 	//   25
						{"MV_COFBRU","2"},; 	//   26
						{"MV_COFPAUT",.T.},; 	//   27
						{"MV_CONTSOC",""},; 	//   28
						{"MV_CONVCFO","1"},; 	//   29
						{"MV_CPCATRI",.F.},; 	//   30
						{"MV_CRDBCOF","N"},;	//   31
						{"MV_CRDBPIS","N"},;	//   32
						{"MV_CROUTSP",""},;	//   33
						{"MV_CRPRERJ",.F.},;	//   34
						{"MV_CSLLBRU","2"},;	//   35
						{"MV_CTRAUTO",.F.},;	//   36
						{"MV_CTRLFOL",.F.},;	//   37
						{"MV_DBRDIF",.T.},;	//   38
						{"MV_DBSTCFR","1"},;	//   39
						{"MV_DBSTCOF","1"},;	//   40
						{"MV_DBSTPIS","1"},;	//   41
						{"MV_DBSTPSR","1"},;	//   42
						{"MV_DECALIQ",.F.},;	//   43
						{"MV_DEDBCOF",""},;	//   44
						{"MV_DEDBPIS",""},;	//   45
						{"MV_DEISSBS",.F.},;	//   46
						{"MV_DESCISS",.F.},;	//   47
						{"MV_DESCSAI",""},;	//   48
						{"MV_DESCZF",.T.},;	//   49
						{"MV_DESPICM ",.T.},;	//   50
						{"MV_DESPSD1","N"},;	//   51
						{"MV_DESZFPC",.F.},;	//   52
						{"MV_DEVRET",.F.},;	//   53
						{"MV_DEVTOT",.T.},;	//   54
						{"MV_DPAGREG",.F.},;	//   55
						{"MV_DSZFSOL",.F.},;	//   56
						{"MV_EASY",""},;	//   57
						{"MV_ESTADO",""},;	//   58
						{"MV_ESTICM",""},;	//   59
						{"MV_FECPMT",""},;	//   60
						{"MV_FRETAUT",.T.},;	//   61
						{"MV_FRETEST",""},;	//   62
						{"MV_FRTBASE",.F.},;	//   63
						{"MV_GERIMPV",""},;	//   64
						{"MV_ICMPAD",0},;	//   65
						{"MV_ICMPAUT",.T.},;	//   66
						{"MV_ICMPFAT",""},;	//   67
						{"MV_ICPAUTA","1"},;	//   68
						{"MV_IMPCSS","S"},;	//   69
						{"MV_INDUPF",""},;	//   70
						{"MV_INITES",.F.},;	//   71
						{"MV_INSIRF","2"},;	//   72
						{"MV_INSSDES",""},;	//   73
						{"MV_IPIBRUT",""},;	//   74
						{"MV_IPINOBS",""},;	//   75
						{"MV_IPIPFAT ",""},;	//   76
						{"MV_IPIZFM",.T.},;	//   77
						{"MV_IRMP232","2"},;	//   78
						{"MV_IRSEMNT",.F.},;	//   79
						{"MV_ISSPRG","N"},;	//   80
						{"MV_LFAGREG",.F.},;	//   81
						{"MV_LIMINSS",0},;	//   82
						{"MV_LJLVFIS",1},;	//   83
						{"MV_MINDETR",0},;	//   84
						{"MV_MKPICPT","1"},;	//   85
						{"MV_NORTE",""},;	//   86
						{"MV_PCFATPC",.F.},;	//   87
						{"MV_PERCATM",0},;	//   88
						{"MV_PEREINT",0},;	//   89
						{"MV_PERFECP",0},;	//   90
						{"MV_PISBRU","2"},;	//   91
						{"MV_PISPAUT",.T.},;	//   92
						{"MV_PRCDEC",.F.},;	//   93
						{"MV_PRODLEI",""},;	//   94
						{"MV_PUPCCST",""},;	//   95
						{"MV_RASTRO","N"},;	//   96
						{"MV_RATDESP",""},;	//   97
						{"MV_RCSTIPI",""},;	//   98
						{"MV_REBICM",.F.},;	//   99
						{"MV_REGESIM",.F.},;	//  100
						{"MV_RNDANG",.F.},;	//  101
						{"MV_RNDCF2",.F.},;	//  102
						{"MV_RNDCF3",.F.},;	//  103
						{"MV_RNDCOF",.F.},;	//  104
						{"MV_RNDCSL",.F.},;	//  105
						{"MV_RNDDES",lCritArr},;	//  106
						{"MV_RNDFUN",.F.},;	//  107
						{"MV_RNDICM",.F.},;	//  108
						{"MV_RNDINS",.F.},;	//  109
						{"MV_RNDIPI",.F.},;	//  110
						{"MV_RNDIRF",.F.},;	//  111
						{"MV_RNDISS",.F.},;	//  112
						{"MV_RNDPIS",.F.},;	//  113
						{"MV_RNDPREC",10},;	//  114
						{"MV_RNDPS2",lCritArr},;	//  115
						{"MV_RNDPS3",.F.},;	//  116
						{"MV_RNDRNE",.T.},;	//  117
						{"MV_RNDSOBR",.T.},;	//  118
						{"MV_RSATIVO",.F.},;	//  119
						{"MV_SIMPLSC",.T.},;	//  120
						{"MV_SM0CONT","1"},;	//  121
						{"MV_SOLBRUT",.F.},;	//  122
						{"MV_SOMAICM",.F.},;	//  123
						{"MV_SOMAIPI",.F.},;	//  124
						{"MV_STFRETE",.F.},;	//  125
						{"MV_STPTPER",""},;	//  126
						{"MV_STREDU",.F.},;	//  127
						{"MV_TESIB",.F.},;	//  128
						{"MV_TESVEND",""},;	//  129
						{"MV_TIPOB","RS/SP/"},;	//  130
						{"MV_TMSUFPG",.F.},;	//  131
						{"MV_TMSVDEP",0},;	//  132
						{"MV_TPABISS","1"},;	//  133
						{"MV_TPALCOF","2"},;	//  134
						{"MV_TPALCSL","2"},;	//  135
						{"MV_TPALPIS","2"},;	//  136
						{"MV_TPNFISS",""},;	//  137
						{"MV_TPSOLCF",""},;	//  138
						{"MV_TXAFRMM",0},;	//  139
						{"MV_TXCOFIN",0},;	//  140
						{"MV_TXCSLL",0},;  	//  141
						{"MV_TXPIS",0},;	   //  142
						{"MV_UFERMS",""},;	//  143
						{"MV_UFPST21",""},;	//  144
						{"MV_USACFPS",.F.},;	//  145
						{"MV_VALDESP",.F.},;	//  146
						{"MV_VALICM",.F.},;	//  147
						{"MV_VISDIRF","1"},;	//  148
						{"MV_XFCOMP",.T.},;	//  149
                   {"MV_B1CATRI",""},;	//  150
                   {"MV_AERN944",0},;  	//  151
                   {"MV_B1CCFST",""},;	// 	152
                   {"MV_DESCDVI",.T.	},;	// 	153
                   {"MV_ALITPDP",0},;	//  154
                   {"MV_B1PTST",""},;	//  155
                   {"MV_PRDDIAT",""} ,;	//  156
                   {"MV_ISSXMUN",.F.},;	//  157
                   {"MV_APURPIS",.F.},;	// 	158
                   {"MV_APURCOF",.F.},;	// 	159
                   {"MV_UFPAUTA",""},; 	// 	160
                   {"MV_ALALIME",0},;	//	161
                   {"MV_DIFALIQ",0},;   	// 	162
                   {"MV_VRETISS",0},;   	// 	163
                   {"MV_VEICICM",.F.},;  	// 	164
                   {"MV_UFIRCE",'{"",""}'},;  	// 	165
                   {"MV_ALTCFIS","00"},;	// 	166
                   {"MV_DC5602",""},;	// 	167
                   {"MV_FISAUCF",.F.},;	//	168
                   {"MV_DSPREIN",.F.	},; 	//  169
                   {"MV_PISCOFP",.F.	},; 	//  170
                   {"MV_FISXMVA",.F.},;	//  171
                   {"MV_C13906",""},;	//  172
                   {"MV_139GNUF",""},;	//  173
                   {"MV_RNDSEST",.F.	},;	//  174
                   {"MV_RPCBIZF",.F.},;	//  175
                   {"MV_PBIPITR",0},;	//  176
                   {"MV_PAUTFOB",""},;	//  177
                   {"MV_VL10925",5000},;	//  178
                   {"MV_REMVFUT",""},;	//  179
                   {"MV_REDIMPO",.F.},;	 //	180
                   {"MV_SNEFCFO",.F.},; // 181
                   {"MV_RPCBIUF",""},;	//  182
                   {"MV_IPI2UNI",.F.},;	//  183
                   {"MV_AGRPERC",'{0,0}'},;	//184
					{"MV_MVAFRP",""},;	//  185
					{"MV_MVAFRE",""},;	//  186
					{"MV_MVAFRU",""},;	//  187
					{"MV_MVAFRC",""},;	//  188
					{"MV_CSTORI",.T.},;	//  189
					{"MV_UFSTZF",""},;	//	190
					{"MV_OPTSIMP",""},;	//	191
					{"MV_ISSZERO",.F.},; //	192
					{"MV_CPRBATV",""},;	//  193
					{"MV_CPRBNF",.F.},; //  194
					{"MV_PPDIFAL",""},;	//	195
					{"MV_BASDUPL",.F.},;//	196
					{"MV_ANTVISS","2"},; // 197
					{"MV_ZRSTNEG",.T.},;  // 198
					{"MV_BASDENT",""},; // 199	 	
					{"MV_LJINTUF",0},;	//200
					{"MV_RATAGRE",.F.},;//201
					{"MV_INTTAF","N"},; // 202
					{"MV_UFBDST",""},; //203
					{"MV_M116FOR",.F.},; //204
					{"MV_CDIFBEN",.F.},;//205
					{"MV_BASDEGO",""},;//206
					{"MV_ANTICMS",.F.},;//207
					{"MV_EISSXM",""},; //208
					{"MV_DBSTCLR","1"},; //209
					{"MV_TXPISST",0},;//210
					{"MV_TXCOFST",0},;//211
					{"MV_B1PISST",""},;//212
					{"MV_B1COFST",""},;//213
					{"MV_CFOTES",""},;//214
					{"MV_CMPALIQ",.F.},;//215
					{"MV_CRPRESC",""},;//216
					{"MV_UFBSTGO",""},;//217
					{"MV_UFSTALQ",""},;//218
					{"MV_BASDSER",""},;//219
					{"MV_BASDSSE",""},;//220
			 		{"MV_EIC0064",.F.},;//221
					{"MV_BASDANT",.T.},;//222
					{"MV_BASDPUF",""},;//223
					{"MV_IBGE886",.F.}}//224

//³IMPORTANTE: TODA VEZ QUE CRIADO NOVO PARAMETRO PARA MATXFIS, DEVERA SER CRIADA A REFERENCIA NA MATXDEF³
//³  E ADD O PARAMETRO NO ARRAY aParam DESTA FUNCAO OBRIGATORIAMENTE NA MESMA POSICAO(NUMERO) DO XDEF.CH ³
For nX:=1 to Len(aParam)
	aAdd(aAllSX6 , GetNewPar((aParam[nX,1]),aParam[nX,2])  )
Next nX

//³ Ao utilizar o Protheus com varias Filiais e possivel que em alguns processos como o de inclusao de Notas Fiscais o usuario altere  ³
//³ a filial atraves da Dialog de seleçao de filiais, com isso se faz necessario que os parametros SX6 sejam novamente carregados para ³
//³ a filial corrente refazendo o cache realizado na variavel aSX6, esta nova carga e controlada pela variavel cSX6FilAnt           ³
cSX6FilAnt := cFilAnt

Return aAllSX6

/*

±±³Fun‡…o    ³ GAIMxFis  ³ Autor ³Demetrio F.de Los Rios³ Data ³20/09/2012³±±
±±³Descri‡…o ³ Retorna os ALIAS existentes no dicionario SX3              ³±±
±±³          ³ Esta funcao foi criada apenas para NAO chamar a funcao     ³±±
±±³          ³ ALIASINDIC() a todo momento. Chamando ao entrar no MATXFIS ³±±
±±³          ³ Os Alias sao verificados atraves do retorno da funcao que  ³±±
±±³          ³ alimenta a STATIC aDic                                ³±±
*/
Function GAIMxFis()

Local nX := 0
Local xRet  := {}
Local aAI_  := {	"CC6",;      // 01
					"CC7",;      // 02
					"CD2",;      // 03
					"CD3",;      // 04
					"CD4",;      // 05
					"CD5",;      // 06
					"CD6",;      // 07
					"CD7",;      // 08
					"CD8",;      // 09
					"CD9",;      // 10
					"CDA",;      // 11
					"CDC",;      // 12
					"CDD",;      // 13
					"CDE",;      // 14
					"CDF",;      // 15
					"CDG",;      // 16
					"CDO",;      // 17
					"CE0",;      // 18
					"MDL",;      // 19
					"SFT",;      // 20
					"SFU",;      // 21
					"SFX",;      // 22
					"CE1",;		 // 23
					"CC2",;		 // 24
					"CFC",;		 // 25
					"SS9",;		 // 26
					"CG1",;		 // 27 
					"F0R" }        //28
					

/*  IMPORTANTE: TODA VEZ QUE CHAMAR O ALIASINDIC() DE UMA NOVA TABELA, DEVERA SER CRIADA A REFERENCIA NA
  MATXDEF E ADD O ALIAS NO ARRAY aAI_ DESTA FUNCAO OBRIGATORIAMENTE NA MESMA POSICAO(NUMERO) DO XDEF.CH*/

For nX:=1 to Len(aAI_)
	aAdd(xRet, AliasIndic(aAI_[nX]) )
Next nX

Return xRet

/*
±±³Fun‡…o    ³ GFPMxFis  ³ Autor ³Demetrio F.de Los Rios³ Data ³20/09/2012³±±
±±³Descri‡…o ³ Retorna se os campos existem no dicionario SX3             ³±±
±±³          ³ Esta funcao foi criada apenas para NAO chamar a funcao     ³±±
±±³          ³ FIELDPOS() a todo momento. Chamando ao entrar no MATXFIS   ³±±
±±³          ³ Os Campos sao verificados atraves do retorno da funcao que ³±±
±±³          ³ alimenta a STATIC aPos                                ³±±
*/
Function GFPMxFis(aSX6)

Local nX     := 0
Local nPos   := 0
Local aAlias := {}
Local aRet 	 := {}
Local lV12Only := .F.
Local cRelSX3 := ""
Local cRPORel := GetRPORelease()
Local cVersao := GetVersao(.F.)
Local aFPCpo := {{"SA1","A1_CALCIRF"},;   // 	 01
					{"SA1","A1_CONTRIB"},;   //      02
					{"SA1","A1_PERCATM"},;   //      03
					{"SA1","A1_PERFECP"},;   //      04
					{"SA1","A1_REGESIM"},;   //      05
					{"SA1","A1_SIMPLES"},;   //      06
					{"SA1","A1_TPESSOA"},;   //      07
					{"SA2","A2_CALCIRF"},;   //      08
					{"SA2","A2_INCLTMG"},;   //      09
					{"SA2","A2_IRPROG"},;    //      10
					{"SA2","A2_NUMDEP"},;    //      11
					{"SA2","A2_RECSEST"},;   //      12
					{"SA2","A2_REGESIM"},;   //      13
					{"SA2","A2_SIMPNAC"},;   //      14
					{"SA2","A2_TPESSOA"},;   //      15
					{"SB1","B1_ALFECOP"},;   //      16
					{"SB1","B1_ALFECST"},;   //      17
					{"SB1","B1_ALFUMAC"},;   //      18
					{"SB1","B1_CHASSI"},;    //      19
					{"SB1","B1_CNATREC"},;   //      20
					{"SB1","B1_CRDPRES"},;   //      21
					{"SB1","B1_DTFIMNT"},;   //      22
					{"SB1","B1_FECOP"},;     //      23
					{"SB1","B1_FECPBA"},;    //      24
					{"SB1","B1_GRPNATR"},;   //      25
					{"SB1","B1_IMPORT"},;    //      26
					{"SB1","B1_PRN944I"},;   //      27
					{"SB1","B1_REGESIM"},;   //      28
					{"SB1","B1_REGRISS"},;   //      29
					{"SB1","B1_TNATREC"},;   //      30
					{"SB1","B1_VMINDET"},;   //      31
					{"SC6","C6_CNATREC"},;   //      32
					{"SC6","C6_DTFIMNT"},;   //      33
					{"SC6","C6_GRPNATR"},;   //      34
					{"SC6","C6_TNATREC"},;   //      35
					{"CC7","CC7_CLANAP"},;   //      36
					{"CC7","CC7_IFCOMP"},;   //      37
					{"CC7","CC7_TPREG"},;    //      38
					{"CD2","CD2_DESCZF"},;   //      39
					{"CD2","CD2_FORMU"},;    //      40
					{"CDA","CDA_IFCOMP"},;   //      41
					{"CDA","CDA_TPLANC"},;   //      42
					{"CDO","CDO_CODREF"},;   //      43
					{"CE0","CE0_NFALIQ"},;   //      44
					{"CE0","CE0_NFALVA"},;   //      45
					{"CE0","CE0_NFBASE"},;   //      46
					{"CE0","CE0_NFVALO"},;   //      47
					{"SD1","D1_ALIQSOL"},;   //      48
					{"SD1","D1_BASEFUN"},;   //      49
					{"SD1","D1_ICMSDIF"},;   //      50
					{"SD1","D1_ITEM"},;      //      51
					{"SD1","D1_MARGEM"},;    //      52
					{"SD1","D1_SLDDEP"},;    //      53
					{"SD2","D2_ALIQSOL"},;   //      54
					{"SD2","D2_BASEFUN"},;   //      55
					{"SD2","D2_ICMSDIF"},;   //      56
					{"SD2","D2_MARGEM"},;    //      57
					{"DUY","DUY_ALQISS"},;   //      58
					{"SE2","E2_BASEIRF"},;   //      59
					{"SE2","E2_FORNISS"},;   //      60
					{"SE2","E2_LOJAISS"},;   //      61
					{"SE2","E2_PRETCOF"},;   //      62
					{"SE2","E2_PRETCSL"},;   //      63
					{"SE2","E2_PRETIRF"},;   //      64
					{"SE2","E2_PRETPIS"},;   //      65
					{"SE2","E2_SEQBX"},;     //      66
					{"SE2","E2_VENCISS"},;   //      67
					{"SE2","E2_VRETCOF"},;   //      68
					{"SE2","E2_VRETCSL"},;   //      69
					{"SE2","E2_VRETIRF"},;   //      70
					{"SE2","E2_VRETPIS"},;   //      71
					{"SE5","E5_BASEIRF"},;   //      72
					{"SE5","E5_PRETCOF"},;   //      73
					{"SE5","E5_PRETCSL"},;   //      74
					{"SE5","E5_PRETIRF"},;   //      75
					{"SE5","E5_PRETPIS"},;   //      76
					{"SE5","E5_VRETCOF"},;   //      77
					{"SE5","E5_VRETCSL"},;   //      78
					{"SE5","E5_VRETIRF"},;   //      79
					{"SE5","E5_VRETPIS"},;   //      80
					{"SED","ED_BASESES"},;   //      81
					{"SED","ED_PERCSES"},;   //      82
					{"SF1","F1_CAE"},;       //      83
					{"SF1","F1_CHVNFE"},;    //      84
					{"SF1","F1_CODNFE"},;    //      85
					{"SF1","F1_CREDNFE"},;   //      86
					{"SF1","F1_DESNTRB"},;   //      87
					{"SF1","F1_EMINFE"},;    //      88
					{"SF1","F1_HORNFE"},;    //      89
					{"SF1","F1_NFELETR"},;   //      90
					{"SF1","F1_NUMRPS"},;    //      91
					{"SF1","F1_TARA"},;   	 //      92
					{"SF1","F1_TPVENT"},;    //      93
					{"SF1","F1_VCTOCAE"},;   //      94
					{"SF2","F2_CAE"},;       //      95
					{"SF2","F2_CHVNFE"},;    //      96
					{"SF2","F2_CODNFE"},;    //      97
					{"SF2","F2_CREDNFE"},;   //      98
					{"SF2","F2_DESNTRB"},;   //      99
					{"SF2","F2_DTDIGIT"},;   //     100
					{"SF2","F2_EMINFE"},;    //     101
					{"SF2","F2_HORNFE"},;    //     102
					{"SF2","F2_NFAGREG"},;   //     103
					{"SF2","F2_NFELETR"},;   //     104
					{"SF2","F2_RECISS"},;    //     105
					{"SF2","F2_TARA"},;      //     106
					{"SF2","F2_TPVENT"},;   //      107
					{"SF2","F2_VCTOCAE"},;   //     108
					{"SF2","F2_VLR_FRT"},;   //     109
					{"SF3","F3_BSREIN"},;   //      110
					{"SF3","F3_CAE"},;   //         111
					{"SF3","F3_CODNFE"},;   //      112
					{"SF3","F3_CRDEST"},;   //      113
					{"SF3","F3_CREDNFE"},;   //     114
					{"SF3","F3_CREDPRE"},;   //     115
					{"SF3","F3_CRPREPE"},;   //     116
					{"SF3","F3_DESCZFR"},;   //     117
					{"SF3","F3_DS43080"},;   //     118
					{"SF3","F3_ECF"},;   //         119
					{"SF3","F3_EMINFE"},;   //      120
					{"SF3","F3_HORNFE"},;   //      121
					{"SF3","F3_MDCAT79"},;   //     122
					{"SF3","F3_NFAGREG"},;   //     123
					{"SF3","F3_NFELETR"},;   //    124
					{"SF3","F3_NUMRPS"},;   //     125
					{"SF3","F3_SIMPLES"},;   //     126
					{"SF3","F3_TPVENT"},;   //     127
					{"SF3","F3_VCTOCAE"},;   //     128
					{"SF3","F3_VFECPMG"},;   //     129
					{"SF3","F3_VFECPMT"},;   //     130
					{"SF3","F3_VFECPRN"},;   //     131
					{"SF3","F3_VFESTMG"},;   //     132
					{"SF3","F3_VFESTMT"},;   //     133
					{"SF3","F3_VFESTRN"},;   //     134
					{"SF3","F3_VL43080"},;   //     135
					{"SF3","F3_VLINCMG"},;   //     136
					{"SF3","F3_VREINT"},;   //      137
					{"SF4","F4_AFRMM"},;   //       138
					{"SF4","F4_AGRCOF"},;   //      139
					{"SF4","F4_AGRDRED"},;   //     140
					{"SF4","F4_AGREGCP"},;   //     141
					{"SF4","F4_AGRPIS"},;   //      142
					{"SF4","F4_AGRRETC"},;   //     143
					{"SF4","F4_ALSENAR"},;   //     144
					{"SF4","F4_ANTICMS"},;   //     145
					{"SF4","F4_APLIIVA"},;   //     146
					{"SF4","F4_APLIRED"},;   //     147
					{"SF4","F4_APLREDP"},;   //     148
					{"SF4","F4_APSCFST"},;   //     149
					{"SF4","F4_ATACVAR"},;   //     150
					{"SF4","F4_BASECOF"},;   //     151
					{"SF4","F4_BASEISS"},;   //     152
					{"SF4","F4_BASEPIS"},;   //     153
					{"SF4","F4_BCPCST"},;   //      154
					{"SF4","F4_BSICMST"},;   //     155
					{"SF4","F4_BSRDICM"},;   //    156
					{"SF4","F4_BSRURAL"},;   //     157
					{"SF4","F4_CALCFET"},;   //     158
					{"SF4","F4_CFABOV"},;   //      159
					{"SF4","F4_CFACS"},;   //       160
					{"SF4","F4_CFPS"},;   //        161
					{"SF4","F4_CLFDSUL"},;   //     162
					{"SF4","F4_CNATREC"},;   //     163
					{"SF4","F4_CODBCC"},;   //      164
					{"SF4","F4_COFBRUT"},;   //     165
					{"SF4","F4_COFDSZF"},;   //     166
					{"SF4","F4_COMPRED"},;   //     167
					{"SF4","F4_CONSIND"},;   //     168
					{"SF4","F4_CONTSOC"},;   //     169
					{"SF4","F4_CPPRODE"},;   //     170
					{"SF4","F4_CPRECTR"},;   //     171
					{"SF4","F4_CPRESPR"},;   //     172
					{"SF4","F4_CRDEST"},;   //      173
					{"SF4","F4_CRDPRES"},;   //     174
					{"SF4","F4_CRDTRAN"},;   //     175
					{"SF4","F4_CREDACU"},;   //     176
					{"SF4","F4_CREDPRE"},;   //     177
					{"SF4","F4_CREDST"},;   //      178
					{"SF4","F4_CROUTGO"},;   //     179
					{"SF4","F4_CROUTSP"},;   //     180
					{"SF4","F4_CRPRELE"},;   //     181
					{"SF4","F4_CRPREPE"},;   //     182
					{"SF4","F4_CRPREPR"},;   //     183
					{"SF4","F4_CRPRERO"},;   //     184
					{"SF4","F4_CRPRESP"},;   //     185
					{"SF4","F4_CRPRSIM"},;   //     186
					{"SF4","F4_CRPRST"},;   //      187
					{"SF4","F4_CSTCOF"},;   //      188
					{"SF4","F4_CSTISS"},;   //      189
					{"SF4","F4_CSTPIS"},;   //      190
					{"SF4","F4_CTIPI"},;   //       191
					{"SF4","F4_DBSTCSL"},;   //     192
					{"SF4","F4_DBSTIRR"},;   //     193
					{"SF4","F4_DESCOND"},;   //     194
					{"SF4","F4_DESPCOF"},;   //     195
					{"SF4","F4_DESPPIS"},;   //     196
					{"SF4","F4_DSPRDIC"},;   //     197
					{"SF4","F4_DTFIMNT"},;   //     198
					{"SF4","F4_DUPLIST"},;   //     199
					{"SF4","F4_ESTCRED"},;   //     200
					{"SF4","F4_GRPNATR"},;   //     201
					{"SF4","F4_ICMSST"},;   //      202
					{"SF4","F4_ICMSTMT"},;   //     203
					{"SF4","F4_INCSOL"},;   //      204
					{"SF4","F4_INDNTFR"},;   //     205
					{"SF4","F4_INTBSIC"},;   //     206
					{"SF4","F4_IPIANT"},;   //      207
					{"SF4","F4_IPIOBS"},;   //      208
					{"SF4","F4_IPIPC"},;   //       209
					{"SF4","F4_ISEFECP"},;   //     210
					{"SF4","F4_ISEFEMG"},;   //     211
					{"SF4","F4_ISEFEMT"},;   //     212
					{"SF4","F4_ISEFERN"},;   //     213
					{"SF4","F4_ISSST"},;   //       214
					{"SF4","F4_LFICMST"},;   //     215
					{"SF4","F4_LFISS"},;   //       216
					{"SF4","F4_MALQCOF"},;   //     217
					{"SF4","F4_MKPSOL"},;   //      218
					{"SF4","F4_MOTICMS"},;   //     219
					{"SF4","F4_NORESP"},;   //      220
					{"SF4","F4_OBSICM"},;   //      221
					{"SF4","F4_OBSSOL"},;   //      222
					{"SF4","F4_OPERSUC"},;   //     223
					{"SF4","F4_PAUTICM"},;   //     224
					{"SF4","F4_PICMDIF"},;   //     225
					{"SF4","F4_PISBRUT"},;   //     226
					{"SF4","F4_PISCOF"},;   //      227
					{"SF4","F4_PISCRED"},;   //     228
					{"SF4","F4_PISDSZF"},;   //     229
					{"SF4","F4_PR35701"},;   //     230
					{"SF4","F4_PSCFST"},;   //      231
					{"SF4","F4_REDANT"},;   //      232
					{"SF4","F4_REDBCCE"},;   //     233
					{"SF4","F4_RGESPST"},;   //     234
					{"SF4","F4_SITTRIB"},;   //     235
					{"SF4","F4_SOMAIPI"},;   //     236
					{"SF4","F4_STCONF"},;   //      237
					{"SF4","F4_TNATREC"},;   //     238
					{"SF4","F4_TPPRODE"},;   //     239
					{"SF4","F4_TRFICM"},;   //      240
					{"SF4","F4_VARATAC"},;   //     241
					{"SF4","F4_VDASOFT"},;   //     242
					{"SF4","F4_VENPRES"},;   //     243
					{"SF7","F7_BSICMST"},;   //     244
					{"SF7","F7_CNATREC"},;   //     245
					{"SF7","F7_DTFIMNT"},;   //     246
					{"SF7","F7_GRUPONC"},;   //     247
					{"SF7","F7_PRCUNIC"},;   //     248
					{"SF7","F7_TNATREC"},;   //     249
					{"SF7","F7_UFBUSCA"},;   //     250
					{"SFB","FB_DESGR"},;   	//       251
					{"SFC","FC_PROV"},;   	//        252
					{"SFP","FP_QTDITEM"},;   //     253
					{"SFP","FP_TIPOFOR"},;   //    254
					{"SFQ","FQ_SEQDES"},;   //      255
					{"SFT","FT_AGREG"},;   //       256
					{"SFT","FT_ALFECMG"},;   //     257
					{"SFT","FT_ALFECMT"},;   //     258
					{"SFT","FT_ALFECRN"},;   //    259
					{"SFT","FT_ALIQSOL"},;   //     260
					{"SFT","FT_ALIQTST"},;   //     261
					{"SFT","FT_ALQFAB"},;   //      262
					{"SFT","FT_ALQFAC"},;   //      263
					{"SFT","FT_ALQFECP"},;   //     264
					{"SFT","FT_ALQFET"},;   //      265
					{"SFT","FT_ALQFUM"},;   //      266
					{"SFT","FT_ALSENAR"},;   //     267
					{"SFT","FT_ANTICMS"},;   //     268
					{"SFT","FT_BASETST"},;   //     269
					{"SFT","FT_BSEFAB"},;   //      270
					{"SFT","FT_BSEFAC"},;   //      271
					{"SFT","FT_BSEFET"},;   //      272
					{"SFT","FT_BSREIN"},;   //      273
					{"SFT","FT_BSSENAR"},;   //     274
					{"SFT","FT_CHVNFE"},;   //      275
					{"SFT","FT_CODBCC"},;   //      276
					{"SFT","FT_CODIF"},;   //       277
					{"SFT","FT_CODNFE"},;   //      278
					{"SFT","FT_COECFST"},;   //     279
					{"SFT","FT_COEPSST"},;   //     280
					{"SFT","FT_CPPRODE"},;   //     281
					{"SFT","FT_CPRESPR"},;   //     282
					{"SFT","FT_CRDPRES"},;   //     283
					{"SFT","FT_CREDNFE"},;   //     284
					{"SFT","FT_CREDPRE"},;   //     285
					{"SFT","FT_CROUTGO"},;   //     286
					{"SFT","FT_CROUTSP"},;   //     287
					{"SFT","FT_CRPREPE"},;   //     288
					{"SFT","FT_CRPREPR"},;   //     289
					{"SFT","FT_CRPRERO"},;   //     290
					{"SFT","FT_CRPRESP"},;   //     291
					{"SFT","FT_CRPRRON"},;   //     292
					{"SFT","FT_CRPRSIM"},;   //     293
					{"SFT","FT_CSTCOF"},;   //      294
					{"SFT","FT_CSTISS"},;   //      295
					{"SFT","FT_CSTPIS"},;   //      296
					{"SFT","FT_DESCICM"},;   //     297
					{"SFT","FT_DESCZFR"},;   //     298
					{"SFT","FT_EMINFE"},;   //      299
					{"SFT","FT_HORNFE"},;   //      300
					{"SFT","FT_INDNTFR"},;   //     301
					{"SFT","FT_MALQCOF"},;   //     302
					{"SFT","FT_MARGEM"},;   //      303
					{"SFT","FT_MVALCOF"},;   //     304
					{"SFT","FT_NFELETR"},;   //     305
					{"SFT","FT_NORESP"},;   //      306
					{"SFT","FT_NUMRPS"},;   //      307
					{"SFT","FT_PAUTCOF"},;   //     308
					{"SFT","FT_PAUTIC"},;   //      309
					{"SFT","FT_PAUTIPI"},;   //     310
					{"SFT","FT_PAUTPIS"},;   //     311
					{"SFT","FT_PAUTST"},;   //      312
					{"SFT","FT_PR43080"},;   //     313
					{"SFT","FT_PRCUNIC"},;   //     314
					{"SFT","FT_PRFDSUL"},;   //     315
					{"SFT","FT_PRINCMG"},;   //     316
					{"SFT","FT_RGESPST"},;   //     317
					{"SFT","FT_TPPRODE"},;   //     318
					{"SFT","FT_UFERMS"},;   //      319
					{"SFT","FT_VALANTI"},;   //     320
					{"SFT","FT_VALFAB"},;   //      321
					{"SFT","FT_VALFAC"},;   //      322
					{"SFT","FT_VALFDS"},;   //      323
					{"SFT","FT_VALFECP"},;   //     324
					{"SFT","FT_VALFET"},;   //      325
					{"SFT","FT_VALFUM"},;   //     326
					{"SFT","FT_VALTST"},;   //      327
					{"SFT","FT_VFECPMG"},;   //     328
					{"SFT","FT_VFECPMT"},;   //     329
					{"SFT","FT_VFECPRN"},;   //     330
					{"SFT","FT_VFECPST"},;   //     331
					{"SFT","FT_VFESTMG"},;   //     332
					{"SFT","FT_VFESTMT"},;   //     333
					{"SFT","FT_VFESTRN"},;   //     334
					{"SFT","FT_VLINCMG"},;   //     335
					{"SFT","FT_VLSENAR"},;   //     336
					{"SFT","FT_VREINT"},;   //      337
					{"SN1","N1_ALIQCOF"},;   //     338
					{"SN1","N1_ALIQPIS"},;   //     339
					{"SN1","N1_CODBCC"},;   //      340
					{"SN1","N1_CSTCOFI"},;   //     341
					{"SN1","N1_CSTPIS"},;   //      342
					{"SUS","US_ALIQIR"},;   //      343
					{"SUS","US_CALCSUF"},;   //     344
					{"SUS","US_CONTRIB"},;   //     345
					{"SUS","US_GRPTRIB"},;   //     346
					{"SUS","US_INSCR"},;   //       347
					{"SUS","US_NATUREZ"},;   //     348
					{"SUS","US_RECCOFI"},;   //     349
					{"SUS","US_RECCSLL"},;   //     350
					{"SUS","US_RECINSS"},;   //     351
					{"SUS","US_RECISS"},;   //      352
					{"SUS","US_RECPIS"},;   //      353
					{"SUS","US_SUFRAMA"},;   //     354
					{"SUS","US_TPESSOA"},;   //     355
					{"SWN","WN_ITEMNF"},;   //      356
					{"SWN","WN_TES"},; 		//       357
					{"SB1","B1_AFABOV"},; 	//       358
					{"SA2","A2_RFABOV"},; 	//       359
					{"SA1","A1_RFABOV"},; 	//       360
					{"SB1","B1_AFACS"},; 	//       361
					{"SA2","A2_RFACS"},; 	//       362
					{"SA1","A1_RFACS"},; 	//       363
					{"SB1","B1_AFETHAB"},;	//       364
					{"SA2","A2_RECFET"},;	//       365
					{"SA1","A1_RECFET"},; 	//       366
					{"SF3","F3_VALTPDP"},;	// 		 367
					{"SF3","F3_TIPANUL"},;	// 		 368
					{"SF3","F3_NCF"	},;		//  	 369
					{"SA1","A1_TPDP"},;		// 		 370
					{"SB1","B1_TPDP"},;		//		 371
					{"SFT","FT_B1DIAT"},;  // 		 372
					{"SB1",aSX6[MV_ALQDFB1]},; 	//		 373
					{"SB1",aSX6[MV_B1PTST]},; 	//	     374
					{"SA1","A1_CRDMA"},;	//	 	375
					{"SA1","A1_CDRDES"},;	//		376
					{"CC2","CC2_PERMAT"},;	//		377
					{"CC2","CC2_PERSER"},;	//		378
					{"CC2","CC2_MDEDMA"},;	//		379
					{"CC2","CC2_MDEDSR"},; 	//		380
					{"SB1","B1_ALFECRN"},; 	//		381
					{"SD2","D2_VALADI"},; 	//		382
					{"SF4","F4_NATOPER"},;	//		383
					{"SBI","BI_COD"},;        //  384
					{"SBI","BI_GRTRIB"},; //      385
					{"SBI","BI_CODIF"},; //       386
					{"SBI","BI_RSATIVO"},; //     387
					{"SBI","BI_POSIPI"},; //      388
					{"SBI","BI_UM"},; //          389
					{"SBI","BI_SEGUM"},; //       390
					{"SBI","BI_AFABOV"},; //      391
					{"SBI","BI_AFACS"},; //       392
					{"SBI","BI_AFETHAB"},; //     393
					{"SBI","BI_TFETHAB"},; //     394
					{"SBI","BI_PICM"},; //        395
					{"SBI","BI_FECOP"},; //       396
					{"SBI","BI_ALFECOP"},; //     397
					{"SBI","BI_ALIQISS"},; //     398
					{"SBI","BI_IMPZFRC"},; //     399
					{"SBI","BI_INT_ICM"},; //     400
					{"SBI","BI_PR43080"},; //     401
					{"SBI","BI_PRINCMG"},; //     402
					{"SBI","BI_ALFECST"},; //     403
					{"SBI","BI_PICMENT"},; //     404
					{"SBI","BI_PICMRET"},; //     405
					{"SBI","BI_IVAAJU"},; //      406
					{"SBI","BI_RASTRO"},; //      407
					{"SBI","BI_VLR_ICM"},; //     408
					{"SBI","BI_VLR_PIS"},; //     409
					{"SBI","BI_VLR_COF"},; //     410
					{"SBI","BI_ORIGEM"},; //      411
					{"SBI","BI_CRDEST"},; //      412
					{"SBI","BI_CODISS"},; //      413
					{"SBI","BI_TNATREC"},; //     414
					{"SBI","BI_CNATREC"},; //     415
					{"SBI","BI_GRPNATR"},; //     416
					{"SBI","BI_DTFIMNT"},; //     417
					{"SBI","BI_IPI"},; //         418
					{"SBI","BI_VLR_IPI"},; //     419
					{"SBI","BI_CNAE"},; //        420
					{"SBI","BI_REGRISS"},; //     421
					{"SBI","BI_REDINSS"},; //     422
					{"SBI","BI_INSS"},; //        423
					{"SBI","BI_IRRF"},; //        424
					{"SBI","BI_REDIRRF"},; //     425
					{"SBI","BI_REDPIS"},; //      426
					{"SBI","BI_PPIS"},; //        427
					{"SBI","BI_PIS"},; //         428
					{"SBI","BI_CHASSI"},; //      429
					{"SBI","BI_RETOPER"},; //     430
					{"SBI","BI_REDCOF"},; //      431
					{"SBI","BI_PCOFINS"},; //     432
					{"SBI","BI_COFINS"},; //      433
					{"SBI","BI_PCSLL"},; //       434
					{"SBI","BI_CONTSOC"},; //     435
					{"SBI","BI_PRFDSUL"},; //     436
					{"SBI","BI_FECP"},; //        437
					{"SBI","BI_FECPBA"},; //      438
					{"SBI","BI_ALFECRN"},; //     439
					{"SBI","BI_ALFUMAC"},; //     440
					{"SBI","BI_PRN944I"},; //     441
					{"SBI","BI_REGESIM"},; //     442
					{"SBI","BI_VLRISC"},; //      443
					{"SBI","BI_CRDPRES"},; //     444
					{"SBI","BI_VMINDET"},; //     445
					{"SBI","BI_IMPORT"},; //      446
					{"SBI","BI_TPDP"},; //        447
					{"SBI","BI_"+Substr(aSX6[MV_ALQDFB1],4) },; //     448
					{"SBI","BI_"+Substr(aSX6[MV_B1PTST] ,4) },; //     449
					{"SBI","BI_"+Substr(aSX6[MV_PRDDIAT],4) },; //     450
					{"SBI","BI_"+Substr(aSX6[MV_B1CALTR],4) },; //     451
					{"SBI","BI_"+Substr(aSX6[MV_B1CATRI],4) },; //     452
					{"SBI","BI_"+Substr(aSX6[MV_ICMPFAT],4) },; //     453
					{"SBI","BI_"+Substr(aSX6[MV_IPIPFAT],4) },; //     454
					{"SBI","BI_"+Substr(aSX6[MV_PUPCCST],4) },; //     455
					{"SBI","BI_"+Substr(aSX6[MV_B1CPSST],4) },; //     456
					{"SBI","BI_"+Substr(aSX6[MV_B1CCFST],4) },; //     457
					{"SBI","BI_"+Substr(aSX6[MV_FECPMT] ,4) },; //     458
					{"SBI","BI_"+Substr(aSX6[MV_ADIFECP],4) },; //     459
					{"SBI","BI_"+Substr(aSX6[MV_ALFECMG],4) },; //     460
					{"SB1","B1_COD"},; //         461
					{"SB1","B1_GRTRIB"},; //      462
					{"SB1","B1_CODIF"},; //       463
					{"SB1","B1_RSATIVO"},; //     464
					{"SB1","B1_POSIPI"},; //      465
					{"SB1","B1_UM"},; //          466
					{"SB1","B1_SEGUM"},; //       467
					{"SB1","B1_TFETHAB"},; //     468
					{"SB1","B1_PICM"},; //        469
					{"SB1","B1_ALIQISS"},; //     470
					{"SB1","B1_IMPZFRC"},; //     471
					{"SB1","B1_INT_ICM"},; //     472
					{"SB1","B1_PR43080"},; //     473
					{"SB1","B1_PRINCMG"},; //     474
					{"SB1","B1_PICMENT"},; //     475
					{"SB1","B1_PICMRET"},; //     476
					{"SB1","B1_IVAAJU"},; //      477
					{"SB1","B1_RASTRO"},; //      478
					{"SB1","B1_VLR_ICM"},; //     479
					{"SB1","B1_VLR_PIS"},; //     480
					{"SB1","B1_VLR_COF"},; //     481
					{"SB1","B1_ORIGEM"},; //      482
					{"SB1","B1_CRDEST"},; //      483
					{"SB1","B1_CODISS"},; //      484
					{"SB1","B1_IPI"},; //         485
					{"SB1","B1_VLR_IPI"},; //     486
					{"SB1","B1_CNAE"},; //        487
					{"SB1","B1_REDINSS"},; //     488
					{"SB1","B1_INSS"},; //        489
					{"SB1","B1_IRRF"},; //        490
					{"SB1","B1_REDIRRF"},; //     491
					{"SB1","B1_REDPIS"},; //      492
					{"SB1","B1_PPIS"},; //        493
					{"SB1","B1_PIS"},; //         494
					{"SB1","B1_RETOPER"},; //     495
					{"SB1","B1_REDCOF"},; //      496
					{"SB1","B1_PCOFINS"},; //     497
					{"SB1","B1_COFINS"},; //      498
					{"SB1","B1_PCSLL"},; //       499
					{"SB1","B1_CONTSOC"},; //     500
					{"SB1","B1_PRFDSUL"},; //     501
					{"SB1","B1_FECP"},; //        502
					{"SB1","B1_VLRISC"},; //      503
					{"SB1","B1_"+Substr(aSX6[MV_ALQDFB1],4) },; //     504
					{"SB1","B1_"+Substr(aSX6[MV_B1PTST] ,4) },; //     505
					{"SB1","B1_"+Substr(aSX6[MV_PRDDIAT],4) },; //     506
					{"SB1","B1_"+Substr(aSX6[MV_B1CALTR],4) },; //     507
					{"SB1","B1_"+Substr(aSX6[MV_B1CATRI],4) },; //     508
					{"SB1","B1_"+Substr(aSX6[MV_ICMPFAT],4) },; //     509
					{"SB1","B1_"+Substr(aSX6[MV_IPIPFAT],4) },; //     510
					{"SB1","B1_"+Substr(aSX6[MV_PUPCCST],4) },; //     511
					{"SB1","B1_"+Substr(aSX6[MV_B1CPSST],4) },; //     512
					{"SB1","B1_"+Substr(aSX6[MV_B1CCFST],4) },; //     513
					{"SB1","B1_"+Substr(aSX6[MV_FECPMT] ,4) },; //     514
					{"SB1","B1_"+Substr(aSX6[MV_ADIFECP],4) },; //     515
					{"SB1","B1_"+Substr(aSX6[MV_ALFECMG],4) },; //     516
					{"SBZ","BZ_PICM"},; //        517
					{"SBZ","BZ_VLR_ICM"},; //     518
					{"SBZ","BZ_INT_ICM"},; //     519
					{"SBZ","BZ_PICMRET"},; //     520
					{"SBZ","BZ_PICMENT"},; //     521
					{"SBZ","BZ_IPI"},; //         522
					{"SBZ","BZ_VLR_IPI"},; //     523
					{"SBZ","BZ_REDPIS"},; //      524
					{"SBZ","BZ_REDCOF"},; //      525
					{"SBZ","BZ_IRRF"},; //        526
					{"SBZ","BZ_ORIGEM"},; //      527
					{"SBZ","BZ_GRTRIB"},; //      528
					{"SBZ","BZ_CODISS"},; //      529
					{"SBZ","BZ_FECP"},; //        530
					{"SBZ","BZ_ALIQISS"},; //     531
					{"SBZ","BZ_PIS"},; //         532
					{"SBZ","BZ_COFINS"},; //      533
					{"SBZ","BZ_PCSLL"},; //       534
					{"SBZ","BZ_ALFUMAC"},; //     535
					{"SBZ","BZ_FECPBA"},; //      536
					{"SBZ","BZ_ALFECRN"},; //     537
					{"SBZ","BZ_CNAE"},; //        538
					{"SBI","BI_CSLL"},; //        539
					{"SB1","B1_CSLL"},; //        540
					{"SBZ","BZ_CSLL"},; //        541
					{"SF4","F4_TPCPRES"},;//       542
					{"SFT","FT_IDSF4"}  ,;  //    543
					{"SFT","FT_IDSF7"}  ,;  //    544
					{"SFT","FT_IDSA1"}  ,;  //    545
					{"SFT","FT_IDSA2"}  ,;  //    546
					{"SFT","FT_IDSB1"}  ,;  //    547
					{"SFT","FT_IDSB5"}  ,;  //    548
					{"SFT","FT_IDSBZ"}  ,;  //    549
					{"SFT","FT_IDSED"}  ,;  //    550
					{"SFT","FT_IDSFB"}  ,; //     551
					{"SF4","F4_IDHIST"} ,;  //    552
					{"SF7","F7_IDHIST"} ,;  //    553
					{"SA1","A1_IDHIST"} ,;  //    554
					{"SA2","A2_IDHIST"} ,;  //    555
					{"SB1","B1_IDHIST"} ,;  //    556
					{"SB5","B5_IDHIST"} ,;  //    557
					{"SBZ","BZ_IDHIST"} ,;  //    558
					{"SED","ED_IDHIST"} ,;  //    559
					{"SFB","FB_IDHIST"} ,;  //    560
					{"SFC","FC_IDHIST"} ,;  //    561
					{"SF1","F1_IDSA1"}  ,;  //    562
					{"SF1","F1_IDSA2"}  ,;  //    563
					{"SF1","F1_IDSED"}  ,;  //    564
					{"SF2","F2_IDSA1"}  ,;  //    565
					{"SF2","F2_IDSA2"}  ,;  //    566
					{"SF2","F2_IDSED"}  ,;  //    567
					{"SD1","D1_IDSF4"}  ,;  //    568
					{"SD1","D1_IDSF7"}  ,;  //    569
					{"SD1","D1_IDSB1"}  ,;  //    570
					{"SD1","D1_IDSBZ"}  ,;  //    571
					{"SD1","D1_IDSB5"}  ,;  //    572
					{"SD2","D2_IDSF4"}  ,;  //    573
					{"SD2","D2_IDSF7"}  ,;  //    574
					{"SD2","D2_IDSB1"}  ,;  //    575
					{"SD2","D2_IDSBZ"}  ,;  //    576
					{"SD2","D2_IDSB5"}  ,;  //    577
					{"SFT","FT_DS43080"},;   //    578
					{"SFT","FT_DESCTOT"},;   //    579
					{"SFT","FT_ACRESCI"},;   //    580
					{"SF4","F4_DEVPARC"},;   //    581
					{"SB5","B5_ALIMEN"} ,; 	 //    582
					{"SF4","F4_ALIMEN"} ,;	 //    583
					{"SF4","F4_PERCATM"},; 	 //    584
					{"SF4","F4_DICMFUN"},;   //    585
					{"SF4","F4_MALQPIS"} ,;  //    586
					{"SD1","D1_VALPMAJ"},;   //    587
					{"SFT","FT_MALQPIS"},;   //    588
					{"SFT","FT_MVALPIS"},;   //    589
					{"SF4","F4_IMPIND"} ,;   //    590
					{"SF4","F4_OPERGAR"},;   //    591
					{"SF4","F4_FRETISS"},;   //    592
					{"SBI","BI_MEPLES"},;  	 //    593
					{"SB1","B1_MEPLES"},; 	 //    594
					{"SS4","S4_CHASSI"},;	 //    595
					{"SS4","S4_VLRISC"},;	 //	   596
					{"SS4","S4_VMINDET"},;	 //    597
					{"SS4","S4_CODIF"},; 		//    598
					{"CFC","CFC_MGLQST"},;	//599
					{"CFC","CFC_ALQSTL"},;	//600
					{"SF4","F4_STLIQ"},;	//601
					{"SS9","S9_MGLQST"},;   //602
					{"SS9","S9_ALQSTL"},;	//603
					{"SED","ED_CALCCID"},;	 //604
					{"SED","ED_PERCCID"},;	 //605
					{"SED","ED_BASECID"},;	 //606
					{"SA2","A2_RECCIDE"},;	 //607
					{"SF7","F7_SITTRIB"},;	 //608
					{"SF7","F7_ORIGEM"},;	 //609
					{"SS1","S1_SITTRIB"},;	 //610
					{"SS1","S1_ORIGEM"},;	 //611
					{"CFC","CFC_MARGEM"},;	 //612
					{"SS9","S9_MARGEM"},;	 //613
					{"SA1","A1_FRETISS"},;   //614
					{"SF4","F4_CV139"},;     //615
					{"SFT","FT_CV139"},;     //616
					{"SF4","F4_RFETALG"},;   //617
					{"CFC","CFC_ALFCPO"},;	 //618
					{"SS9","S9_ALFCPO"},;	 //619
					{"CFC","CFC_FCPAUX"},;	 //620
					{"SS9","S9_FCPAUX"},;	 //621
					{"CFC","CFC_FCPXDA"},;	 //622
					{"SS9","S9_FCPXDA"},;	 //623
					{"CFC","CFC_FCPINT"},;	 //624
					{"SS9","S9_FCPINT"},;	 //625
					{"SD1","D1_BASNDES"},;	 //626
					{"SD1","D1_ICMNDES"},;  //627
					{"CFC","CFC_CODPRD"},;	 //628
					{"SD2","D2_IDCFC"},;	 //629
					{"SD1","D1_IDCFC"},;	 //630
					{"SF4","F4_PARTICM"},;	 //631
					{"CD2","CD2_PARTIC"},;	 //632
					{"CC7","CC7_CODREF"},;	//633
					{"CFC","CFC_RDCTIM"},; //634
					{"SF4","F4_BSICMRE"},; //635
					{"SB1","B1_UPRC"},;      //636
					{"SF4","F4_ALICRST"},;   //637
					{"SF4","F4_TRANFIL"},;   //638
					{"CC2","CC2_BASISS"},;   //639
					{"SED","ED_IRRFCAR"},;   //640
					{"SED","ED_BASEIRC"},;   //641
					{"SF7","F7_MSBLQD" },;   //642
					{"SB1",AllTrim(aSX6[MV_PAUTFOB]) },; //643 - Campo de Pauta ICMS
					{"CC2","CC2_CPOM"},;     //644
					{"SF4","F4_IPIVFCF"},;	//645
					{"SF3","F3_BASECPM"},;	//646
					{"SF3","F3_ALQCPM"},;	//647
					{"SF3","F3_VALCPM"},;	//648
					{"SF4","F4_RDBSICM"},; 	//649
					{"SF3","F3_BASEFMP"},; 	//650
					{"SF3","F3_VALFMP"},; 	//651
					{"SF3","F3_ALQFMP"},;	//652
					{"SED","ED_CALCFMP"},;	//653
					{"SED","ED_PERQFMP"},; 	//654
					{"SF3","F3_VALFMD "},;	//655
					{"SB1","B1_AFAMAD"},;	//656
					{"SA2","A2_RECFMD"},;	//657
					{"SA1","A1_RECFMD"},;	//658
					{"SF4","F4_CFAMAD"},;	//659
					{"SFT","FT_BSEFM" },;	//660
					{"SFT","FT_ALQFMD"},;	//661
					{"SFT","FT_VALFMD"},;	//662
					{"SF4","F4_DESCISS"},;  //663
					{"CDA","CDA_VL197"},;   //664
					{"CE0","CE0_VL197"},;	//665
					{"CC2","CC2_TPDIA"},;	//666
					{"SF4","F4_OUTPERC"},;	//667
					{"SF4","F4_PISMIN"},;  //668
					{"SF4","F4_COFMIN"},;  //669
					{"SF4","F4_IPIMIN"},;  //670
					{"SB1","B1_CONV"},;     //671
					{"SBZ","BZ_PPIS"},; 	//672
					{"SBZ","BZ_PCOFINS"},; 	//673
					{"SF4","F4_CUSENTR"},; 	//674
					{"SA1","A1_INCLTMG"},; 	//675
					{"SBI","BI_ALFECMG"},; 	//676
					{"SBI",Substr(aSX6[MV_MVAFRP],6) },; //677
					{"SB1",Substr(aSX6[MV_MVAFRP],6) },; //678
					{"SF7",Substr(aSX6[MV_MVAFRE],6) },; //679
					{"SS9",Substr(aSX6[MV_MVAFRU],6) },; //680
					{"SS1",Substr(aSX6[MV_MVAFRE],6) },; //681
					{"CFC",Substr(aSX6[MV_MVAFRU],6) },; //682
					{"SB1",Substr(aSX6[MV_MVAFRC],6) },; //683
					{"SBI",Substr(aSX6[MV_MVAFRC],6) },; //684
					{"CFC","CFC_MVAES"},;	//685
					{"SS9","SS9_MVAES"},;	//686
					{"SFT","FT_SERSAT"},;	//687
					{"SF3","F3_SERSAT"},;	//688
					{"CC7","CC7_CLANC"},;	//689
					{"CDA","CDA_CLANC"},;	//690
					{"SFT","FT_BASNDES"},;	//691
					{"SFT","FT_ICMNDES"},;	//692					
					{"SF3","F3_BASNDES"},;	//693
					{"SF3","F3_ICMNDES"},;	//694
					{"SB1","B1_GRPCST"},;	//695
					{"SF4","F4_GRPCST"},;	//696
					{"SFT","FT_GRPCST"},;	//697
					{"CD2","CD2_GRPCST"},;	//698
					{"SF4","F4_IPIPECR"},;	//699
					{"SF4","F4_TXAPIPI"},;	//700
					{"SB1","B1_CEST"},;		//701
					{"SFT","FT_CEST"},;		//702
					{"CD2","CD2_CEST"},;		//703
					{"SF4","F4_CALCCPB"},;	//704
					{"SD1","D1_BASECPB"},;	//705
					{"SD1","D1_VALCPB"},;	//706
					{"SD1","D1_ALIQCPB"},;	//707
					{"SD2","D2_BASECPB"},;	//708
					{"SD2","D2_VALCPB"},;	//709
					{"SD2","D2_ALIQCPB"},;	//710
					{"SF3","F3_BASECPB"},;	//711
					{"SF3","F3_VALCPB"},;	//712
					{"SF3","F3_ALIQCPB"},;	//713
					{"SFT","FT_BASECPB"},;	//714
					{"SFT","FT_VALCPB"},;	//715
					{"SFT","FT_ALIQCPB"},; 	//716
					{"SB5","B5_CODATIV"},; 	//717
					{"SFT","FT_ATIVCPB"},;	//718
					{"CG1","CG1_ALIQ"},;  	 //719
					{"CD2","CD2_PICMDF"},;	//720
					{"SF3","F3_SERSAT"},;	//721
					{"SFT","FT_SERSAT"},;	//722
					{"SFT","FT_DIFAL"},;	//723
					{"SF3","F3_DIFAL"},;	//724
					{"SF4","F4_DIFAL"},;	//725
					{"CD2","CD2_PDDES"},;	//726
					{"CD2","CD2_PDORI"},;	//727
					{"CD2","CD2_VDDES"},;	//728
					{"CD2","CD2_ADIF"},;	//729
					{"CD2","CD2_PFCP"},;	//730
					{"CD2","CD2_VFCP"},;	//731
					{"SFT","FT_PDORI"},;	//732
					{"SFT","FT_PDDES"},;	//733
					{"SFT","FT_VFCPDIF"},;	//734
					{"SF3","F3_VFCPDIF"},;	//735
					{"SFT","FT_BASEDES"},;	//736
					{"SF3","F3_BASEDES"},;	//737
					{"SBI","BI_CEST"},;		//738
					{"CD2","CD2_DESONE"},;	//739
					{"SF4","F4_BASCMP"},;	//740
					{"CD2","CD2_PDEVOL"},;	//741
					{"SA2","A2_CONTRIB"},;	//742
					{"SF4","F4_DUPLIPI"},;	//743
					{"SD1","D1_ALIQCMP"},;	//744
					{"SD2","D2_ALIQCMP"},;	//745
					{"SF4","F4_TXAPIPI"},;	//746
					{"SA1","A1_SIMPNAC"},;   //747
					{"SF4","F4_FTRICMS"},;   //748
					{"SD2","D2_FTRICMS"},;   //749
					{"SFT","FT_FTRICMS"},;   //750
					{"SD2","D2_VRDICMS"},;   //751
					{"SFT","FT_VRDICMS"},;   //752
					{"SD1","D1_FTRICMS"},;   //753
					{"SD1","D1_VRDICMS"},;   //754
					{"SF3","F3_BSICMOR"},;	//755
					{"SFT","FT_BSICMOR"},;	//756
					{"SF4","F4_AGRISS"},;	//757
					{"SF4","F4_CFUNDES"},;	//758
					{"SF4","F4_CIMAMT"},;	//759 
					{"SF4","F4_CFASE"},;		//760
					{"SB1","B1_AFUNDES"},;	//761
					{"SB1","B1_AIMAMT"},;	//762 
					{"SB1","B1_AFASEMT"},;	//763 
					{"SA1","A1_RFUNDES"},;	//764 
					{"SA1","A1_RIMAMT"},;	//765
					{"SA1","A1_RFASEMT"},;	//766 
					{"SA2","A2_RFUNDES"},;	//767 
					{"SA2","A2_RIMAMT"},;	//768 
					{"SA2","A2_RFASEMT"},;	//769 
					{"SF1","F1_VALFUND"},;	//770 
					{"SF1","F1_VALIMA"},;	//771 
					{"SF1","F1_VALFASE"},;	//772 
					{"SF2","F2_VALFUND"},;	//773 
					{"SF2","F2_VALIMA"},;	//774 
					{"SF2","F2_VALFASE"},;	//775 
					{"SD1","D1_VALFUND"},;	//776 
					{"SD1","D1_BASFUND"},;	//777 
					{"SD1","D1_ALIFUND"},;	//778 
					{"SD1","D1_VALIMA"},;	//779 
					{"SD1","D1_BASIMA"},;	//780 
					{"SD1","D1_ALIIMA"},;	//781
					{"SD1","D1_VALFASE"},;	//782
					{"SD1","D1_BASFASE"},;	//783
					{"SD1","D1_ALIFASE"},;	//784
					{"SD2","D2_VALFUND"},;	//785 
					{"SD2","D2_BASFUND"},;	//786 
					{"SD2","D2_ALIFUND"},;	//787 
					{"SD2","D2_VALIMA"},;	//788 
					{"SD2","D2_BASIMA"},;	//789 
					{"SD2","D2_ALIIMA"},;	//790 
					{"SD2","D2_VALFASE"},;	//791 
					{"SD2","D2_BASFASE"},;	//792 
					{"SD2","D2_ALIFASE"},;	//793 
					{"SFT","FT_VALFUND"},;	//794 
					{"SFT","FT_BASFUND"},;	//795 
					{"SFT","FT_ALIFUND"},;	//796 
					{"SFT","FT_VALIMA"},;	//797 
					{"SFT","FT_BASIMA"},;	//798 
					{"SFT","FT_ALIIMA"},;	//799
					{"SFT","FT_VALFASE"},;	//800 
					{"SFT","FT_BASFASE"},;	//801
					{"SFT","FT_ALIFASE"},;	//802
					{"SF3","F3_VALFUND"},;	//803 
					{"SF3","F3_VALIMA"},;	//804 
					{"SF3","F3_VALFASE"},;	//805
					{"SFT","FT_PRCMEDP"},;	//806
					{"SF3","F3_PRCMEDP"},;	//807			
					{"F0R","F0R_INDICE"},;   //808     
					{"SF4","F4_INDVF"},;   //809            
					{"SFT","FT_INDICE"},;   //810
					{"CFC","CFC_ADICST"},;   //811
					{"SS9","SS9_ADICST"},; //812
					{"SFT","FT_TAFKEY"},;	//813
					{"SF4","F4_AGRPEDG"},;	//814
					{"SFT","FT_VALPEDG"},;	//815
					{"SF3","F3_VALPEDG"},;	//816
					{"CFC","CFC_PICM"},;	//817
					{"SS9","S9_PICM"},;	//818
					{"SB5","B5_VLRCID"},;	//819
					{"SS5","S5_VLRCID"},;	//820
					{"SF4","F4_CSOSN"},;	//821   
					{"SFT","FT_CSOSN"},;	//822
					{"SA2","A2_CALCINP"},;	//823
					{"SED","ED_CALCINP"},;	//824
					{"SED","ED_PERCINP"},;	//825					
					{"SD1","D1_BASEINP"},;	//826
					{"SFT","FT_BASEINP"},;	//827
					{"SF3","F3_BASEINP"},;	//828					
					{"SD1","D1_PERCINP"},;	//829					
					{"SFT","FT_PERCINP"},;	//830
					{"SF3","F3_PERCINP"},;	//831					
					{"SD1","D1_VALINP"},;	//832					
					{"SFT","FT_VALINP"},;	//833
					{"SF3","F3_VALINP"},;	//834
					{"SFT","FT_CNAE"},;     //835
					{"SFT","FT_TRIBMUN"},;  //836
					{"SFT","FT_CLIDEST"},;  //837
					{"SFT","FT_LOJDEST"},;   //838
					{"CE1","CE1_TRIBMU"},;  //839
					{"CE1","CE1_CNAE"},;     //840
					{"CE1","CE1_RMUISE"},;   //841
					{"SBI","BI_TRIBMUN"},;	//842
					{"SB1","B1_TRIBMUN"},;   //843
					{"SS4","S4_TRIBMUN"},;	 //844
					{"SF3","F3_CNAE"},;		 //845
					{"SF3","F3_TRIBMUN"},;	 //846
					{"SF1","F1_ADIANT"},;	 //847
					{"SB1","B1_"+Substr(aSX6[MV_B1PISST],4) },; // 848
					{"SB1","B1_"+Substr(aSX6[MV_B1COFST],4) },; // 849
					{"CFC","CFC_VLICMP"},;	 //850
					{"CFC","CFC_VL_ICM"},;	 //851
					{"SS9","S9_VLICMP"},;	 //852
					{"SS9","S9_VL_ICM"},;	 //853
					{"CDA","CDA_CODREF"},;	 //854
					{"SFT","FT_VOPDIF"},;  //855
					{"SD1","D1_BASEPRO"},;  //856
					{"SD2","D2_BASEPRO"},;  //857
					{"SFT","FT_BASEPRO"},;  //858
					{"SD1","D1_ALIQPRO"},;  //859
					{"SD2","D2_ALIQPRO"},;  //860
					{"SFT","FT_ALIQPRO"},;  //861
					{"SD1","D1_VALPRO"},;  //862
					{"SD2","D2_VALPRO"},;  //863
					{"SFT","FT_VALPRO"},;  //864
					{"SF4","F4_ALIQPRO"},;  //865
					{"SFT","FT_ICMSDIF"},;  //866
					{"SM2", aSX6[MV_INDUPF]},; //867
					{"SD1","D1_BASFEEF"},;  //868
					{"SD2","D2_BASFEEF"},;  //869
					{"SFT","FT_BASFEEF"},;  //870
					{"SD1","D1_ALQFEEF"},;  //871
					{"SD2","D2_ALQFEEF"},;  //872
					{"SFT","FT_ALQFEEF"},;  //873
					{"SD1","D1_VALFEEF"},;  //874
					{"SD2","D2_VALFEEF"},;  //875
					{"SFT","FT_VALFEEF"},;  //876
					{"SF4","F4_ALQFEEF"},;   //877
					{"SFT","FT_NFISCAN"},;  //878
					{"SF3","F3_NFISCAN"},;  //879
					{"SA2","A2_DEDBSPC"},;   //880
					{"SF4","F4_DEDDIF"},;    //881
					{"SF4","F4_FCALCPR"},;   //882
					{"CFC","CFC_VL_ANT"}}    //883

//  IMPORTANTE: TODA VEZ QUE CRIADO NOVO TRATAMENTO DE FIELDPOS(), DEVERA SER CRIADA A REFERENCIA NA MATXDEF
//  E ADD NO ARRAY aFPCpo DESTA FUNCAO OBRIGATORIAMENTE NA MESMA POSICAO(NUMERO) DO XDEF.CH

For nX := 1 to Len(aFPCpo)
	lV12Only := IIf(Len(aFPCpo[nX]) >= 3, aFPCpo[nX,3], .F.) 
	cRelSX3 := IIf(Len(aFPCpo[nX]) >= 4, aFPCpo[nX,4], "")  
	nPos := aScan( aAlias , {|x| x[1] == aFPCpo[nX,01] } )
	If nPos == 0
		aAdd( aAlias , { aFPCpo[nX,01] , AliasIndic(aFPCpo[nX,01]) } )
		nPos := Len(aAlias)
	EndIf
	aAdd(aRet , IIf( xFisVldRel(cVersao, cRPORel, lV12Only, cRelSX3) .And. aAlias[nPos,02] .And. (aFPCpo[nX,01])->(FieldPos(aFPCpo[nX,02])) > 0 , .T. , .F. ) )
Next nX

Return aRet

/******************************************************* FUNCOES ESPECIFICAS ***************************************************
*																																				 *
*                         					  Funcoes retiradas do MATXFIS em 10/02/2015                                         *
* 																																				 *
********************************************************************************************************************************/


/*/
±±³Funcao    ³xFisLdImp ³ Autor ³ Eduardo Riera         ³ Data ³20.08.2003³±±
±±³Descri‡…o ³Demonstra os impostos tratados pelo sistema                 ³±±
±±³Retorno   ³ExpA1: Array com os impostos no formato:                    ³±±
±±³          ³       [1] Codigo do imposto                                ³±±
/*/
Function xFisLdImp()

Local aCodImp := {}
Local nX      := 0

aadd(aCodImp,"ICM")
aadd(aCodImp,"IPI")
aadd(aCodImp,"ICA")
aadd(aCodImp,"SOL")
aadd(aCodImp,"CMP")
aadd(aCodImp,"ISS")
aadd(aCodImp,"IRR")
aadd(aCodImp,"INS")
aadd(aCodImp,"COF")
aadd(aCodImp,"CSL")
aadd(aCodImp,"PIS")
aadd(aCodImp,"PS2")
aadd(aCodImp,"CF2")
aadd(aCodImp,"RUR")
aadd(aCodImp,"CPB")

For nX := 1 To NMAXIV
	aadd(aCodImp,"IV"+StrZero(nX,1))
Next nX

Return(aCodImp)

/*/
±±³Funcao    ³xFisRefLd³ Autor ³ Eduardo Riera         ³ Data ³20.08.2003³±±
±±³Descri‡…o ³Demonstra as referencias dos impostos de uma tabela         ³±±
±±³Retorno   ³ExpA1: Array com os impostos no formato:                    ³±±
±±³          ³       [1] Codigo do imposto                                ³±±
±±³          ³       [2] Campo da Base do imposto                         ³±±
±±³          ³       [3] Campo da Aliquota do imposto                     ³±±
±±³          ³       [4] Campo do Valor do imposto                        ³±±
±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
±±³          ³ExpC2: Tipo de Imposto                                      ³±±
±±³          ³       "IT" - Por item                                      ³±±
±±³          ³       "NF" - Por documento                                 ³±±
/*/
Function xFisRefLd(cAlias,cTipo)

Local aArea       := GetArea()
Local aReferencia := MaFisSXRef(cAlias)
Local aImposto    := {}
Local aCodImp     := {}
Local nX          := 0
Local nY          := 0

DEFAULT cTipo := "IT"

aadd(aCodImp,"ICM")
aadd(aCodImp,"IPI")
aadd(aCodImp,"ICA")
aadd(aCodImp,"SOL")
aadd(aCodImp,"CMP")
aadd(aCodImp,"ISS")
aadd(aCodImp,"IRR")
aadd(aCodImp,"INS")
aadd(aCodImp,"COF")
aadd(aCodImp,"CSL")
aadd(aCodImp,"PIS")
aadd(aCodImp,"PS2")
aadd(aCodImp,"CF2")
aadd(aCodImp,"RUR")
aadd(aCodImp,"FET")
aadd(aCodImp,"FAB")
aadd(aCodImp,"FAC")
aadd(aCodImp,"INA")
aadd(aCodImp,"CID")
aadd(aCodImp,"CPM")
aadd(aCodImp,"FMP")
aadd(aCodImp,"FMD")
aadd(aCodImp,"CPB")

For nX := 1 To NMAXIV
	aadd(aCodImp,"IV"+StrZero(nX,1))
Next nX

aadd(aCodImp,"PS3")
aadd(aCodImp,"CF3")

For nX := 1 To Len(aCodImp)
	aadd(aImposto,{aCodImp[nX],0,0,0})
	nY := aScan(aReferencia,{|x| x[2]=cTipo+"_BASE"+aCodImp[nX]})
	If nY <> 0
		aImposto[nX][2] := aReferencia[nY][1]
	EndIf
	nY := aScan(aReferencia,{|x| x[2]=cTipo+"_ALIQ"+aCodImp[nX]})
	If nY <> 0
		aImposto[nX][3] := aReferencia[nY][1]
	EndIf
	nY := aScan(aReferencia,{|x| x[2]=cTipo+"_VAL"+aCodImp[nX]})
	If nY <> 0
		aImposto[nX][4] := aReferencia[nY][1]
	EndIf
Next nX

RestArea(aArea)

Return(aImposto)

/*
±±³Funcao    xFisDc5602 ³ Autor ³Erick G. Dias          ³ Data ³20/08/2013³±±
±±³Descri‡…o ³Função que irá verificar se o item terá ou não a isenção    ³±±
±±³          ³de PIS e COFINS conforme o decreto 5602,ou não a isenção    ³±±
±±³Descri‡…o ³Função que irá verificar se o item terá ou não a isenção    ³±±
*/

Function xFisDc5602(nVlItem,cNCM,cCodNat,aSX6)

Local lRet			:= .F.
Local clMVDRE5602	:= aSX6[MV_DC5602]
Local cConteud		:= ""
Local cCod			:= ""
Local nPosNCM		:= 0
Local nPosCod		:= 0
Local nVal			:= 0

clMVDRE5602 := LeParSeq("MV_DC5602")
nPosNCM	:= At(alltrim(cNCM),clMVDRE5602)

IF nPosNCM > 0
	//Procura o código desta NCM
	cConteud := substr(clMVDRE5602,nPosNCM,at("/",substr(clMVDRE5602,nPosNCM)))
	nPosCod  := at(cCodNat,cConteud)
	If nPosCod > 1
		//Buscar o valor máximo para este código
		cCod := substr(cConteud,nPosCod,at(",",substr(cConteud,nPosCod))-1)
		nVal := val(SubStr(cCod,5))
		//Se o valor do item da nota fiscal for menor que o valor máximo para esta NCM e este código, então a alíquota será reduzida.
		IF nVlItem <= nVal
			lRet:=.T.
		EndIF
	EndIF
EndIF

Return lRet

/*
±±³Funcao    ³xFisSitTri ³ Autor ³                       ³ Data ³         ³±±
±±³Descri‡…o ³                                                            ³±±*/
Function xFisSitTri(aSX6,aPos)
Local	cProduto	:=	""
Local	cOrigem 	:=	""
Local	cSitTrib	:=	""
Local	nXProd		:=	0
Local	nPosVal	:=	0
Local	nPosQtdVen	:=	0
Local  dEmissao 	:= CtoD("//")
Local  cCpoProd 	:= ""
Local 	cVarProd 	:= ""
Local 	cVarEmis 	:= ""
Local	nPosC6_TES	:= 0

//Se o preco de venda for menor que o preço de pauta não aplica a redução
//Atende ao Decreto Nº 51703 DE 31/07/2014 PARA RS
If Type("aHeader") <> "U"
	nPosVal    := aScan(aHeader,{|x| AllTrim(x[2])=="C6_VALOR"})
	nPosQtdVen := aScan(aHeader,{|x| AllTrim(x[2])=="C6_QTDVEN"})
	nPosC6_TES := aScan(aHeader,{|x| AllTrim(x[2])=="C6_TES"})
EndIf

If aSX6[MV_FISAUCF] .And. FindFunction( "XFciGetOrigem" )
	
	If IsInCallStack( "MATA410" ) // Pedido de venda
		cCpoProd := "C6_PRODUTO"
		cVarProd := "M->C6_PRODUTO"
		dEmissao := M->C5_EMISSAO
	ElseIf IsInCallStack( "MATA415" ) // Orçamento
		cCpoProd := "CK_PRODUTO"
		cVarProd := "M->CK_PRODUTO"
		dEmissao := M->CJ_EMISSAO
	ElseIf IsInCallStack( "FATA300" ) // Oportunidade
		cCpoProd := "ADZ_PRODUT"
		cVarProd := "M->ADZ_PRODUT"
		dEmissao := M->ADY_DATA
	EndIf
	
	If !Empty(cCpoProd) .And. !Empty(cVarProd) .And. !Empty(dEmissao)

		If SX7->X7_CAMPO $ cCpoProd .And. Type(cVarProd) <> "U"
			cProduto := &(cVarProd)
		Elseif Type('aCols')=='A' .And. Type('aHeader')=='A'
			nXProd := aScan(aHeader,{|x| AllTrim(x[2]) == cCpoProd})
			cProduto := aCols[n,nXProd]
		EndIf
		
		cOrigem  := XFciGetOrigem( cProduto , dEmissao )[1]

	EndIf
Endif

If !Empty(cProduto)
	dbSelectArea("SB1")
	dbSetOrder(1)
	MsSeek(xFilial("SB1") + cProduto)
EndIf

If SB1->B1_TS <> "   " .And. nPosC6_TES > 0 .And. SB1->B1_TS == aCols[n,nPosC6_TES]
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4") + SB1->B1_TS)
ElseIf nPosC6_TES > 0 .And. !Empty(aCols[n,nPosC6_TES])
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4") + aCols[n,nPosC6_TES])	
EndIf

If aPos[FP_F4_RDBSICM] .And. ((SF4->F4_RDBSICM == "2") .And. Type('aCols')=='A' .And. ((aCols[n][nPosVal] / aCols[n][nPosQtdVen]) < SB1->B1_INT_ICM))				
	cSitTrib:= "00"
Else
	cSitTrib:= SF4->F4_SITTRIB
EndIf

If Empty(cOrigem)
	If aSX6[MV_ARQPROP] == .T. .And. aSX6[MV_ARQPROD]<>"SBZ"
		cOrigem := SB1->B1_ORIGEM
	Elseif aSX6[MV_ARQPROD]=="SBZ"
		cOrigem := Iif( !Empty( SBZ->BZ_ORIGEM ) , SBZ->BZ_ORIGEM , SB1->B1_ORIGEM )
	Else
		cOrigem := SB1->B1_ORIGEM
	Endif
Endif	     
	
//para produtos integrados com WMS, se a TES movimentar estoque carrega o Serviço,Endereço de Saida
If IsInCallStack( "MATA410" )
	nPosCod    := aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRODUTO"})
	nPosCodTes := aScan(aHeader,{|x| AllTrim(x[2])=="C6_TES"})
	nPosSer    := aScan(aHeader,{|x| AllTrim(x[2])=="C6_SERVIC"})
	nPosEnd    := aScan(aHeader,{|x| AllTrim(x[2])=="C6_ENDPAD"})

	If nPosSer > 0 .And. IntDl(aCols[n][nPosCod]) .And. !Empty(aCols[n][nPosCodTes])
		SF4->(dbSetOrder(1))
		SF4->(MsSeek(xFilial("SF4")+aCols[n][nPosCodTes]))
		If SF4->(!Eof()) .And. SF4->F4_ESTOQUE == "S"
			SB5->(dbSetOrder(1))
			If SB5->(MsSeek(xFilial("SB5")+aCols[n][nPosCod])) .And. Empty(aCols[n][nPosSer])
				If SB5->(FieldPos("B5_SERVSAI")) > 0
					aCols[n][nPosSer] := SB5->B5_SERVSAI
				EndIf
				If SB5->(FieldPos("B5_ENDSAI")) > 0
					aCols[n][nPosEnd] := SB5->B5_ENDSAI
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return cOrigem + cSitTrib

/*±±³Fun‡…o    ³ xFisSBCpo    ³ Autor ³ Alexandre Lemes   ³ Data ³06/12/2012³±±
  ±±³Descri‡…o ³ Retorna o Conteudo do Campo Dependendo do Alias Informado. ³±±
  ±±³          ³ O Front Loja Utiliza o Arquivo SBI Como Arq. de Produtos.  ³±±*/
Function xFisSBCpo(cNome, aSX6, cAliasPROD, cCpoSBZ)

Local aArea      := GetArea()
Local nPosSB1    := 0
Local nPosSBI    := 0
Local nPosSBZ    := 0
Local xValor     := Nil
Local lExistSBZ  := .F.

If cAliasPROD == "SB1" .And. aSX6[MV_ARQPROD] == "SBZ" // Se existir registro no SBZ (Indicadores de Produtos) busca as informacoes desta tabela
	SBZ->(dbSetOrder(1))
	lExistSBZ := SBZ->( MsSeek( xFilial("SBZ") + SB1->B1_COD ) )
	nPosSBZ   := SBZ->( FieldPos( "BZ_" + cNome ) )
	If lExistSBZ .And. cNome $ cCpoSBZ .And. nPosSBZ > 0 .And. IIf( aSX6[MV_ARQPROP] , !Empty(SBZ->(FieldGet( nPosSBZ ))) , .T. )
		xValor := SBZ->( FieldGet( nPosSBZ ) )
	Else
		xValor := SB1->( FieldGet( FieldPos( "B1_"+cNome ) ) )
	EndIf
Else
	If cAliasPROD <> "SB1" .And. !Empty( nPosSBI := (cAliasPROD)->(FieldPos( Right(cAliasPROD,2) + "_" + cNome ) ) )
		xValor := (cAliasPROD)->( FieldGet( nPosSBI ) )
	ElseIf !Empty( nPosSB1 := SB1->(FieldPos( "B1_"+cNome ) ) )
		xValor := SB1->( FieldGet( nPosSB1 ) )
	EndIf
EndIf

Restarea(aArea)

Return(xValor)

/*
±±³Funcao     ³xFisRtComp     ³ Autor ³ Luciana Pires        ³ Data ³ 09.04.2008 ³±±
±±³Descricao  ³Retorna os valores da nota fiscal de complemento de ICMS       ³±±
±±³Parametros ³cAlOri   - Defino Alias da tabela pelo tipo (se Cliente/Forn)  ³±±
*/
Function xFisRtComp(cAlOri,nRecOri,aSX6)

Local aArea			:= GetArea()
Local cAlias      	:= If(cAlOri == "C","SD2","SD1")
Local cIndex      	:= ""
Local cQuery		:= ""
Local lQuery      	:= .F.
Local lComplem		:= .F.
Local lMvxfc    	:= aSX6[MV_XFCOMP]

#IFDEF TOP
	Local nX       	:= 0
	Local aStru    	:= {}
#ELSE
	Local cChave	:= ""
#ENDIF

If !lMvxfc // Se .F. nao verificar notas complementares de ICMS.
	Return(lComplem)
Endif

dbSelectArea(cAlias)
(cAlias)->(DbSetOrder(1))
ProcRegua(LastRec())

#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		lQuery := .T.
		If !(Alltrim(cAlOri)=="C")
			cAlias := "SD1_COMP"
			aStru  := SD1->(dbStruct())
			cQuery := "SELECT D1_FILIAL, D1_NFORI, D1_SERIORI, D1_ITEMORI, D1_TIPO, "
			cQuery +=         "D1_PICM, D1_BASEICM, D1_VALICM, D1_TES "
			cQuery += "FROM "+RetSqlName("SD1")+" SD1 "
			cQuery += "WHERE D1_FILIAL='"+xFilial("SD1")+"' AND "
			cQuery +=        "D1_FORNECE = '"+SD1->D1_FORNECE+"' AND "
			cQuery +=        "D1_LOJA = '"+SD1->D1_LOJA+"' AND "
			cQuery +=        "D1_NFORI='"+SD1->D1_DOC+"' AND "
			cQuery +=        "D1_SERIORI='"+SD1->D1_SERIE+"' AND "
			cQuery +=        "D1_ITEMORI='"+SD1->D1_ITEM+"' AND "
			cQuery +=        "D1_TIPO='I' AND "
			cQuery +=        "D_E_L_E_T_=' ' "
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		Else
			cAlias := "SD2_COMP"
			aStru  := SD2->(dbStruct())
			cQuery := "SELECT D2_FILIAL, D2_NFORI, D2_SERIORI, D2_ITEMORI, D2_TIPO, "
			cQuery +=         "D2_PICM, D2_BASEICM, D2_VALICM, D2_TES "
			cQuery += "FROM "+RetSqlName("SD2")+" SD2 "
			cQuery += "WHERE D2_FILIAL='"+xFilial("SD2")+"' AND "
			cQuery +=        "D2_CLIENTE = '"+SD2->D2_CLIENTE+"' AND "
			cQuery +=        "D2_LOJA = '"+SD2->D2_LOJA+"' AND "
			cQuery +=        "D2_NFORI='"+SD2->D2_DOC+"' AND "
			cQuery +=        "D2_SERIORI='"+SD2->D2_SERIE+"' AND "
			cQuery +=        "D2_ITEMORI='"+SD2->D2_ITEM+"' AND "
			cQuery +=        "D2_TIPO='I' AND "
			cQuery +=        "D_E_L_E_T_=' ' "
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		Endif
		For nX := 1 To Len(aStru)
			If aStru[nX][2] <> "C" .And. FieldPos(aStru[nX][1])<>0
				TcSetField(cAlias,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
			EndIf
		Next nX
		dbSelectArea(cAlias)
	Else
#ENDIF
	cIndex := CriaTrab(NIL,.F.)
    If !(Alltrim(cAlOri)=="C")
	    cChave := "D1_FILIAL+D1_NFORI+D1_SERIORI+D1_ITEMORI+D1_TIPO"
		cQuery := "D1_FILIAL=='"+xFilial("SD1")+"' .And. "
		cQuery += "D1_FORNECE=='"+SD1->D1_FORNECE+"' .And. "
		cQuery += "D1_LOJA=='"+SD1->D1_LOJA+"' .And. "
		cQuery += "D1_NFORI=='"+SD1->D1_DOC+"' .And. "
		cQuery += "D1_SERIORI=='"+SD1->D1_SERIE+"' .And. "
		cQuery += "D1_ITEMORI=='"+SD1->D1_ITEM+"' .And. "
		cQuery += "D1_TIPO=='I' "
	Else
	    cChave := "D2_FILIAL+D2_NFORI+D2_SERIORI+D2_ITEMORI+D2_TIPO"
		cQuery := "D2_FILIAL=='"+xFilial("SD2")+"' .And. "
		cQuery += "D2_CLIENTE=='"+SD2->D2_CLIENTE+"' .And. "
		cQuery += "D2_LOJA=='"+SD2->D2_LOJA+"' .And. "
		cQuery += "D2_NFORI=='"+SD2->D2_DOC+"' .And. "
		cQuery += "D2_SERIORI=='"+SD2->D2_SERIE+"' .And. "
		cQuery += "D2_ITEMORI=='"+SD2->D2_ITEM+"' .And. "
		cQuery += "D2_TIPO=='I' "
	Endif
    IndRegua(cAlias,cIndex,cChave,,cQuery)
    nIndex := RetIndex(cAlias)

	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF

	If !(Alltrim(cAlOri)=="C")
		dbSelectArea("SD1")
	Else
		dbSelectArea("SD2")
	Endif

    dbSetOrder(nIndex+1)
    dbSelectArea(cAlias)
    ProcRegua(LastRec())
   	dbGoTop()
#IFDEF TOP
	Endif
#ENDIF

Do While !(cAlias)->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se achei a nota de complemento ja       ³
	//³posso voltar para a funcao original     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lComplem := .T.
	Exit
Enddo

If !lQuery
	If !(Alltrim(cAlOri)=="C")
		RetIndex("SD1")
	Else
		RetIndex("SD2")
	Endif
	dbClearFilter()
	Ferase(cIndex+OrdBagExt())
Else
	dbSelectArea(cAlias)
	dbCloseArea()
Endif

RestArea(aArea)

Return(lComplem)

/*/
±±³Funcao    ³xFisAvTes³ Autor ³ Edson Maricate         ³ Data ³02.02.2000³±±
±±³Descri‡…o ³Verifica se o TES pode ser utilizada na operacao.           ³±±
±±³Parametros³ExpC1: Tipo de movimentacao - E Entrada ou Saida            ³±±
±±³          ³ExpC2: Codigo da TES                                        ³±±
/*/
Function xFisAvTes(cOperacao,cTes)

Local lRet := .T.

Do Case
	Case cOperacao == "E"
		If SubStr(cTes,1,1) >= "5" .And. cTES <> "500"
			HELP("   ",1,"INV_TE")
			lRet := .F.
		EndIf
	Case cOperacao == "S"
		If !SubStr(cTes,1,1) >= "5" .Or. cTES == "500"
			HELP("   ",1,"INV_TS")
			lRet := .F.
		EndIf
EndCase

Return lRet

/*±±³Programa  ³xFisCDA  ³ Autor ³ Gustavo G. Rueda      ³ Data ³13/12/2007³±±
  ±±³Descri‡…o ³Funcao de gravacao/exclusao das informacoes do documento    ³±±
  ±±³          ³ fiscal referente ao lancamento fiscal da apuracao de icms. ³±±
  ±±³Parametros³nItem -> Numero do item                                     ³±±
  ±±³          ³nTipo -> Tipo de processamento da funcao MaFisAjIt          ³±±
  ±±³          ³lExclui -> Flag de exclusao.                                ³±±
  ±±³          ³cChaveSF -> Chave para posicionamento do CDA                ³±±
  ±±³          ³cFormul -> Indicado de formulario proprio                   ³±±
  ±±³          ³cAlias -> Alias da tabela utilizada para gravar o CDA.      ³±±*/
Function xFisCDA(nItem,nTipo,lExclui,cChaveSF,cFormul,cAlias,aDic,aPos,aNfItem,lReproc)

Local	aGrava	:=	{}
Local	cTpMov	:=	"S"
Local	lRet	:=	.F.
Local	nI		:=	0

Default nItem	 := Nil
Default lExclui	 := .F.
Default cChaveSF	 := SF2->("S"+F2_ESPECIE+"S"+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)
Default cFormul	 := "S"
Default cAlias	 := "SF2"
Default lReproc  := .F.

If !aDic[AI_CDA]
	Return lRet
EndIf

cTpMov := Left(cChaveSF,1)

// Reprocessamento: Só exclui os lançamentos que não foram incluidos manualmente (CDA_CALPRO == "1") pois
// a CDA será gravada a partir do TES e, neste caso, os lançamentos manuais não seriam gerados novamente.

If lExclui	
	If CDA->(MsSeek(xFilial("CDA")+cChaveSF))
		While !CDA->(Eof()) .And. xFilial("CDA")+cChaveSF == CDA->(CDA_FILIAL+CDA_TPMOVI+CDA_ESPECI+CDA_FORMUL+CDA_NUMERO+CDA_SERIE+CDA_CLIFOR+CDA_LOJA) .And. IIf(lReproc, CDA->CDA_CALPRO == "1", .T.) 
			RecLock("CDA",.F.)
			CDA->(dbDelete())
			MsUnLock()
			CDA->(FkCommit())
			CDA->(dbSkip())
		EndDo
	EndIf
Else
	aGrava	:=	MaFisAjIt(nItem,nTipo)
	For nI := 1 To Len(aGrava)
		If CDA->(MsSeek(xFilial("CDA")+cChaveSF+PadR(aGrava[nI,1],TamSx3("CDA_NUMITE")[1])+aGrava[nI,7]))
			RecLock("CDA",.F.)
		Else
			RecLock("CDA",.T.)
			CDA->CDA_FILIAL	:=	xFilial("CDA")
			CDA->CDA_TPMOVI	:=	cTpMov
			CDA->CDA_FORMUL	:=	cFormul
			If cTpMov=="S"
				CDA->CDA_ESPECI	:= (cAlias)->F2_ESPECIE
				CDA->CDA_NUMERO	:= (cAlias)->F2_DOC
				SerieNfId("CDA",1,"CDA_SERIE",,,,(cAlias)->F2_SERIE )
				CDA->CDA_CLIFOR	:= (cAlias)->F2_CLIENTE
				CDA->CDA_LOJA	:= (cAlias)->F2_LOJA
			Else
				CDA->CDA_ESPECI	:= (cAlias)->F1_ESPECIE
				CDA->CDA_NUMERO	:= (cAlias)->F1_DOC
				SerieNfId("CDA",1,"CDA_SERIE",,,,(cAlias)->F1_SERIE )
				CDA->CDA_CLIFOR	:= (cAlias)->F1_FORNECE
				CDA->CDA_LOJA	:= (cAlias)->F1_LOJA
			EndIf
			CDA->CDA_NUMITE	:=	PadR(aGrava[nI,1],TamSx3("CDA_NUMITE")[1])
			CDA->CDA_SEQ	:=	aGrava[nI,7]
			If aPos[FP_CDA_VL197]
				CDA->CDA_VL197 :=  aGrava[nI,10]
			EndIf
		EndIf
		CDA->CDA_CODLAN	:=	aGrava[nI,2]
		CDA->CDA_CALPRO	:=	aGrava[nI,3]
		CDA->CDA_BASE	:=	aGrava[nI,4]
		CDA->CDA_ALIQ	:=	aGrava[nI,5]
		CDA->CDA_VALOR	:=	aGrava[nI,6]
		If aPos[FP_CDA_IFCOMP]
			CDA->CDA_IFCOMP	:= aGrava[nI,8]
		EndIf
		If aPos[FP_CDA_TPLANC]
			CDA->CDA_TPLANC	:= aGrava[nI,9]
		EndIf
		If aPos[FP_CDA_CLANC]
			CDA->CDA_CLANC	:= aGrava[nI,11]
		EndIf		
		IF aPos[FP_CDA_CODREF]
			CDA->CDA_CODREF := aGrava[nI,12]
		Endif
		
		MsUnLock()
		CDA->(FkCommit())
	Next nI

	//Tratamento para deletar os registros que nao foram reaproveitados acima no caso de reutilizacao de numeracao de nota
	If ValType(aNfItem) == "A"
		If CDA->(MsSeek(xFilial("CDA")+cChaveSF))
			While !CDA->(Eof()) .And. CDA->(CDA_FILIAL+CDA_TPMOVI+CDA_ESPECI+CDA_FORMUL+CDA_NUMERO+CDA_SERIE+CDA_CLIFOR+CDA_LOJA) == xFilial("CDA")+cChaveSF
				If aScan(aNfItem, {|x| AllTrim(x[IT_ITEM]) == AllTrim(CDA->CDA_NUMITE)}) == 0
					RecLock("CDA",.F.)
					CDA->(dbDelete())
					MsUnLock()
					CDA->(FkCommit())
				EndIf
				CDA->(dbSkip())
			EndDo
		EndIf
	EndIf

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³Fun‡„o    ³xFisGetRF³ Autor ³ Eduardo Riera         ³ Data ³08.08.2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de avalicao das referencias existentes em uma         ³±±
±±³          ³expressao string.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Expressao contendo as referencias.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com a seguinte estrutura                        ³±±
±±³          ³       [1] Codigo da Referencia                              ³±±
±±³          ³       [2] Nome do programa vinculado a referencia           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo verificar e retornar as referen³±±
±±³          ³cias da funcao fiscal com base numa expressao string.        ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function xFisGetRF(cValid)

Local nPRefer := 0
Local cRefer  := ""
Local cProg   := ""

cValid	:= Upper(StrTran(cValid," ",""))

Do Case
Case ( "MAFISREF"$cValid )
	nPRefer := AT('MAFISREF("',cValid) + 10
	cValid  := SubStr(cValid,nPRefer)
	cRefer  := SubStr(cValid,1,AT(',',cValid)-2)
	cValid  := SubStr(cValid,AT(',',cValid)+1)
	cProg   := SubStr(cValid,2,AT(',',cValid)-3)
Case ( "MAFISGET"$cValid )
	nPRefer := AT('MAFISGET("',cValid) + 10
	cValid  := SubStr(cValid,nPRefer)
	cRefer  := SubStr(cValid,1,AT(')',cValid)-2)
EndCase

Return({cRefer,cProg})

/*/
±±³Fun‡…o    ³xFisRelImp³ Autor ³ Edson Maricate       ³ Data ³21.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array contendo todos os impostos suportados pelos³±±
±±³          ³arquivos passados para a funcao.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Codigo de referencia ao programa                    ³±±
±±³          ³ExpA2 : Array contendo o Alias dos arquivos                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA103,MATA116,MATA119,MATA150,MATA120,MATA930             ³±±
/*/
Function xFisRelImp(cProg,aAlias,aSX6,aRefSX3)

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())
Local aRet		:= {}
Local nX        := 0
Local nY        := 0

DEFAULT aRefSX3 := {}

dbSelectArea("SX3")
dbSetOrder(1)

For nX := 1 to Len(aAlias)

	If aScan(aRefSX3,{|x| x[1] == aAlias[nX]}) == 0 // Verifica se o alias solicitado esta no cache de memoria e adiciona as referencia ao cache de memoria
		MsSeek(aAlias[nX])
		While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == aAlias[nX]
			If "MAFISREF"$AllTrim(UPPER(SX3->X3_VALID))
				// Cria o Array contendo a relacao Campo x Referencia
				// [RELIMP] : [1] - Alias
				//            [2] - Campo
				//            [3] - Referencia

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para o campo F1_II que em NFs do SIGAEIC nao pode carregar o ³
				//³valid pois zera o calculo, porem em Notas de importacao feitas no SIGACOM o VALID deve existir.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(AllTrim(X3_CAMPO) == "F1_II" .And. ("MAFISREF"$UPPER(X3_VALID)) .And. aSX6[MV_EASY] == "S")
				  aadd( aRefSX3 , { aAlias[nX] , AllTrim(X3_CAMPO) , xFisGetRF(SX3->X3_VALID)[1] } )
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf

	For nY := 1 To Len(aRefSX3) // Obtem as referencias do cache de memoria
		If aRefSx3[nY][1] == aAlias[nX]
			aadd( aRet , { aAlias[nX] , aRefSx3[nY][2] , aRefSx3[nY][3] } )
		EndIf
	Next nY

Next nX

RestArea(aAreaSX3)
RestArea(aArea)

Return aRet

/*±±³Funcao    ³MaFisImpLd³ Autor ³ Eduardo Riera         ³ Data ³11.08.2003³±±
  ±±³Descri‡…o ³Carregar os valores de impostos gravados em um arquivo      ³±±
  ±±³Retorno   ³ExpA1: Array com os impostos no formato:                    ³±±
  ±±³          ³       [1] Codigo do imposto                                ³±±
  ±±³          ³       [2] Base do imposto                                  ³±±
  ±±³          ³       [3] Aliquota do imposto                              ³±±
  ±±³          ³       [4] Valor do imposto                                 ³±±
  ±±³Parametros³ExpC1: Alias do arquivo                                     ³±±
  ±±³          ³ExpC2: Tipo de Imposto                                      ³±±
  ±±³          ³       "IT" - Por item                                      ³±±
  ±±³          ³       "NF" - Por documento                                 ³±±*/
Function xFisImpLd(cAlias,cTipo,cCursor)

Local aArea       := GetArea()
Local aReferencia := MaFisSXRef(cAlias)
Local aImposto    := {}
Local aCodImp     := {}
Local nX          := 0
Local nY          := 0

DEFAULT cTipo   := "IT"
DEFAULT cCursor := cAlias

aadd(aCodImp,"ICM")
aadd(aCodImp,"IPI")
aadd(aCodImp,"ICA")
aadd(aCodImp,"SOL")
aadd(aCodImp,"CMP")
aadd(aCodImp,"ISS")
aadd(aCodImp,"IRR")
aadd(aCodImp,"INS")
aadd(aCodImp,"COF")
aadd(aCodImp,"CSL")
aadd(aCodImp,"PIS")
aadd(aCodImp,"PS2")
aadd(aCodImp,"CF2")
aadd(aCodImp,"RUR")
aadd(aCodImp,"FET")
aadd(aCodImp,"FAB")
aadd(aCodImp,"FAC")
aadd(aCodImp,"INA")
aadd(aCodImp,"CPB")

For nX := 1 To NMAXIV
	aadd(aCodImp,"IV"+StrZero(nX,1))
Next nX

For nX := 1 To Len(aCodImp)
	aadd(aImposto,{aCodImp[nX],0,0,0})
	nY := aScan(aReferencia,{|x| x[2]=cTipo+"_BASE"+aCodImp[nX]})
	If nY <> 0
		aImposto[nX][2] := (cCursor)->(FieldGet(FieldPos(aReferencia[nY][1])))
	EndIf
	nY := aScan(aReferencia,{|x| x[2]=cTipo+"_ALIQ"+aCodImp[nX]})
	If nY <> 0
		aImposto[nX][3] := (cCursor)->(FieldGet(FieldPos(aReferencia[nY][1])))
	EndIf
	nY := aScan(aReferencia,{|x| x[2]=cTipo+"_VAL"+aCodImp[nX]})
	If nY <> 0
		aImposto[nX][4] := (cCursor)->(FieldGet(FieldPos(aReferencia[nY][1])))
	EndIf
Next nX

nY := 0

For nX := 1 To Len(aImposto)
	If !Empty(aImposto[nX])
		If aImposto[nX][4] == 0
			aImposto := aDel(aImposto,nX)
			nX--
		Else
			nY++
		EndIf
	EndIf
Next nX

aImposto := aSize(aImposto,nY)
RestArea(aArea)

Return(aImposto)

/*/
MaFisAtuSF3 - Edson Maricate-21.02.2000 
Esta rotina tem como objetivo atualizar os livros fiscais com base em uma nota fiscal de entrada ou saida.
/*/
Function xFisAtuSF3(nCaso, cTpOper, nRecNF, cAlias, cPDV, cCNAE, cFunOrig, nCD2, cCodSef, cSerSat, cNfisCanc, aNFCab, aNFItem, cAliasPROD, aPE, aSX6, aDic, aPos )

Local aArea		:= GetArea()
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aLivro	:= {}
Local aFixos 	:= {}
Local aRecSF3	:= {}
Local aRecSFT   := {}
Local aSF3      := {}
Local aSFT      := {}
Local aWriteSFT := {}
Local alAreaX   := {}
Local alAreaY   := {}
Local aNFEletr	:= {"",cTod(""),"","",0,""}
Local cCtaCont	:= ""
Local cCliFor	:= ""
Local cLoja		:= ""
Local cNumNF	:= ""
Local cSerie	:= ""
Local dDEmissao	:= ""
Local cEspecie	:= ""
Local cFormul	:= ""
Local cQuery    := ""
Local cTpVent	:= ""
Local cCAE		:= ""
Local cChvNfe	:= ""
Local cClieForn := ""
Local cLojac    := ""
Local cSeriec   := ""
Local cNfAgreg  := ""
Local cAliasSF3 := "SF3"
Local cAliasSFT := "SFT"
Local cAliasCD2 := "CD2"
Local dEntrada	:= Ctod("")
Local dDtCAE	:= Ctod("")
Local nVlrTotal	:= 0
Local nY        := 0
Local nX        := 0
Local nZ        := 0
Local nA        := 0
Local nPautaPis := 0
Local nPautaCof := 0
Local nlBsIGVSF3:= 0
Local nPosTesX  := 0
Local lObserv	:= .F.
Local lQuery    := .F.
Local lIsenEP	:= .F.
Local lNFEletr	:= .F.
Local lNFEArg	:= .F.
Local lSped		:= cPaisLoc == "BRA" .And. aDic[AI_SFU] .And. aDic[AI_SFX] .And. aDic[AI_CD3] .And.;
					aDic[AI_CD4] .And. aDic[AI_CD5] .And. aDic[AI_CD6] .And. aDic[AI_CD7] .And.;
					aDic[AI_CD8] .And. aDic[AI_CD9] .And. aDic[AI_CDC] .And. aDic[AI_CDD] .And.;
					aDic[AI_CDE] .And. aDic[AI_CDF] .And. aDic[AI_CDG]
Local lChvNfe	:= .F.
Local lNfagrSF2 := IIf(aPos[FP_F2_NFAGREG] ,.T.,.F.) // Numero NF Agregada
Local lNfagrSF3 := IIf(aPos[FP_F3_NFAGREG] ,.T.,.F.) // Numero NF Agregada
Local lTipFoSFP := IIf(aPos[FP_FP_TIPOFOR] ,.T.,.F.) // Tipo de formulario
Local lQtdItSFP := IIf(aPos[FP_FP_QTDITEM] ,.T.,.F.) // Qtde de item na Nota fiscal
Local lProcArg  := .F. // se é processo da Argentina para gerar varias faturas
Local cItemNF	:= StrZero(0,TamSx3("D2_ITEM")[1],0)			// Item da NF
Local lIcmSTTran:= .F.
Local lIndicSFT := aDic[AI_SFT]
Local nFecRN 	:=0
Local nFecStRn  :=0
Local lTAFVldAmb:= FindFunction("TAFVldAmb") .And. TAFVldAmb("1") .And. FindFunction("DocFisxTAF")
Local lVldIntTAF:= .T.
Local aAreaSL1    := {}
Local lLegislacao := ""
Local cAliasReproc:= ""
Local cLjEspecie  := ""

If cPaisLoc == "ARG" .And. lNfagrSF2 .And. lNfagrSF3 .And. lTipFoSFP .And. lQtdItSFP ;
	.And. AllTrim(FunName())$"MATA465N|MATA467N|MATA468N" .And. aSX6[MV_CTRLFOL]
	lProcArg := .T. // se é processo da Argentina para gerar varias faturas
Endif

DEFAULT cPDV    := ""
DEFAULT cCNAE   := ""
DEFAULT cFunOrig:= ""
DEFAULT nCD2	:= 0
DEFAULT cCodSef := ""
DEFAULT cSerSat := ""
DEFAULT cNfisCanc := ""

If !Empty(cSerSat)
	aNFCab[NF_SERSAT] := cSerSat
EndIf

cAliasReproc:= Iif( cFunOrig == "MATA930", cAlias , "SF2" )

Do Case
Case cTpOper == "E"
	If Empty(cAlias)
		cAlias := "SF1"
		dbSelectArea("SF1")
		MsGoto(nRecNF)
	EndIf
	cCliFor	 := (cAlias)->F1_FORNECE
	cLoja	 := (cAlias)->F1_LOJA
	cNumNF	 := (cAlias)->F1_DOC
	cSerie	 := (cAlias)->F1_SERIE
	dDEmissao:= (cAlias)->F1_EMISSAO
	cEspecie := (cAlias)->F1_ESPECIE
	cFormul	 := (cAlias)->F1_FORMUL
	dEntrada := (cAlias)->F1_DTDIGIT

	//Integracao Protheus x TAF - NATIVA.                              
	//A instrucao impede que documentos fiscais de entrada de terceiros
	//F1_FORMUL <> "S" ao serem excluidos, chame desnecessariamente    
	//o JOB de Integracao do TAF.                                      
	If nCaso == 2 .And. cFormul <> "S"  
		lVldIntTAF	:= .F.
	EndIf

	If cPaisLoc <> "BRA"
		cTipo:=(cAlias)->F1_TIPO
	Endif

	// Verifica se a NF esta carregada nas Funcoes Fiscais.
	If nCaso == 1 .And. !MaFisFound("NF")
		MaFisIniNF(1,nRecNF)
	EndIf
	// Gravar Livro Fiscal da NF refrente ao Despacho.
	If cPaisLoc == "ARG"
		If nCaso == 1 .And. (cAlias)->F1_TIPO_NF == "9"
			MaFisF3Eic(nCaso)
		EndIf
	EndIf
	//Campos da Nota Fiscal Eletronica
	lNFEletr := aPos[FP_F1_NFELETR] .And.;
					aPos[FP_F1_EMINFE]  .And.;
					aPos[FP_F1_HORNFE]  .And.;
					aPos[FP_F1_CODNFE]  .And.;
					aPos[FP_F1_CREDNFE] .And.;
					aPos[FP_F3_NFELETR] .And.;
					aPos[FP_F3_EMINFE]  .And.;
					aPos[FP_F3_HORNFE]  .And.;
					aPos[FP_F3_CODNFE]  .And.;
					aPos[FP_F3_CREDNFE]
	If lNFEletr
		aNFEletr[01] := (cAlias)->F1_NFELETR
		aNFEletr[02] := (cAlias)->F1_EMINFE
		aNFEletr[03] := (cAlias)->F1_HORNFE
		aNFEletr[04] := (cAlias)->F1_CODNFE
		aNFEletr[05] := (cAlias)->F1_CREDNFE
		If aPos[FP_F1_NUMRPS]
			aNFEletr[06] := (cAlias)->F1_NUMRPS
		Endif
	Endif
	//Campos da NFe Argentina
	lNFEArg	:= 		cPaisLoc== "ARG" .And.;
					aPos[FP_F1_TPVENT] .And.;
					aPos[FP_F1_CAE] .And.;
					aPos[FP_F1_VCTOCAE] .And.;
					aPos[FP_F3_TPVENT] .And.;
					aPos[FP_F3_CAE] .And.;
					aPos[FP_F3_VCTOCAE]
	If lNFEArg
		cTPVent := 	(cAlias)->F1_TPVENT
		cCAE	:=	(cAlias)->F1_CAE
		dDtCAE	:= 	(cAlias)->F1_VCTOCAE
	Endif
	//Campo da NF-e SPED
	lChvNfe	:= IIf( aPos[FP_F1_CHVNFE] .And. aPos[FP_FT_CHVNFE],.T.,.F.)
	If lChvNfe
		cChvNfe := 	(cAlias)->F1_CHVNFE
	Endif
OtherWise
	If Empty(cAlias)
		cAlias := "SF2"
		dbSelectArea("SF2")
		MsGoto(nRecNF)
	EndIf

	cCliFor	 := (cAlias)->F2_CLIENTE
	cLoja	 := (cAlias)->F2_LOJA
	cNumNF	 := (cAlias)->F2_DOC
	cSerie	 := (cAlias)->F2_SERIE
	dDEmissao:= (cAlias)->F2_EMISSAO
	cEspecie := (cAlias)->F2_ESPECIE
	cFormul	 := IIf(cPaisLoc == "BRA"," ",(cAlias)->F2_FORMUL)

	If cPaisLoc <> "BRA"
		dEntrada := IIf( aPos[FP_F2_DTDIGIT] , (cAlias)->F2_DTDIGIT , dDataBase )
		cTipo    :=(cAlias)->F2_TIPO
	Else
		dEntrada :=(cAlias)->F2_EMISSAO
	Endif

	// Verifica se a NF esta carregada nas Funcoes Fiscais.( Inclusao )
	If nCaso == 1 .And. !MaFisFound("NF")
		MaFisIniNF(2,nRecNF)
	EndIf
	//Campos da Nota Fiscal Eletronica
	lNFEletr	:= 	aPos[FP_F2_NFELETR].And.;
					aPos[FP_F2_EMINFE] .And.;
					aPos[FP_F2_HORNFE] .And.;
					aPos[FP_F2_CODNFE] .And.;
					aPos[FP_F2_CREDNFE].And.;
					aPos[FP_F3_NFELETR].And.;
					aPos[FP_F3_EMINFE] .And.;
					aPos[FP_F3_HORNFE] .And.;
					aPos[FP_F3_CODNFE] .And.;
					aPos[FP_F3_CREDNFE]
	If lNFEletr
		aNFEletr[01] := (cAlias)->F2_NFELETR
		aNFEletr[02] := (cAlias)->F2_EMINFE
		aNFEletr[03] := (cAlias)->F2_HORNFE
		aNFEletr[04] := (cAlias)->F2_CODNFE
		aNFEletr[05] := (cAlias)->F2_CREDNFE
	Endif
	//Campos da NFe Argentina
	lNFEArg	:= 		cPaisLoc== "ARG" .And.;
					aPos[FP_F2_TPVENT] .And.;
					aPos[FP_F2_CAE]    .And.;
					aPos[FP_F2_VCTOCAE].And.;
					aPos[FP_F3_TPVENT] .And.;
					aPos[FP_F3_CAE]    .And.;
					aPos[FP_F3_VCTOCAE]
	If lNFEArg
		cTPVent := 	(cAlias)->F2_TPVENT
		cCAE	:=	(cAlias)->F2_CAE
		dDtCAE	:= 	(cAlias)->F2_VCTOCAE
	Endif
	//Campo da NF-e SPED
	lChvNfe	:= Iif( aPos[FP_F2_CHVNFE]  .And. aPos[FP_FT_CHVNFE],.T.,.F.)
	If lChvNfe
		cChvNfe := 	(cAlias)->F2_CHVNFE
	Endif
EndCase

Do Case
	//Inclusao dos movimentos fiscais - Cabecalho e Item
	Case nCaso == 1 .And. nCD2 == 0
	//Inclusao dos movimentos fiscais
	//Tratamento de recuperacao de registros deletados do SF3
	dbSelectArea("SF3")
	dbSetOrder( IIf( cTpOper == "S" .Or. cFormul == "S" , 5 , 4 ) )
	#IFDEF TOP
		If TcSrvType()<>"AS/400"
			cAliasSF3 := "MaFisAtuSF3"
			lQuery    := .T.
			cQuery := "SELECT F3_FILIAL,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,"
			cQuery += "F3_LOJA,F3_CFO,F3_FORMUL,F3_DTCANC, R_E_C_N_O_ SF3RECNO "
			cQuery += "FROM "+RetSqlName("SF3")+" SF3 "
			cQuery += "WHERE SF3.F3_FILIAL='"+xFilial("SF3")+"' AND "
			cQuery += "SF3.F3_SERIE='"+cSerie+"' AND "
			cQuery += "SF3.F3_NFISCAL='"+cNumNF+"' AND "
			If !(cTpOper=="S".Or.cFormul=="S")
				cQuery += "SF3.F3_CLIEFOR='"+cCliFor+"' AND "
				cQuery += "SF3.F3_LOJA='"+cLoja+"' AND "
			EndIf
			cQuery += "SF3.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SF3->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF3)
			TcSetField(cAliasSF3,"F3_DTCANC","D",8,0)
		Else
	#ENDIF
		MsSeek(xFilial("SF3")+IIf(cTpOper=="S".Or.cFormul=="S",cSerie+cNumNF,cCliFor+cLoja+cNumNF+cSerie))
		#IFDEF TOP
		EndIf
		#ENDIF

	While (!Eof().And. (cAliasSF3)->F3_FILIAL == xFilial("SF3") .And.;
			(cAliasSF3)->F3_NFISCAL == cNumNF .And.;
			(cAliasSF3)->F3_SERIE == cSerie .And.;
			IIf(cTpOper=="S".Or.cFormul=="S",.T.,(cAliasSF3)->F3_CLIEFOR == cCliFor .And.;
			(cAliasSF3)->F3_LOJA == cLoja) )
		If 	( (Substr((cAliasSF3)->F3_CFO,1,1) < "5" .And. (cAliasSF3)->F3_FORMUL == "S" )  .Or.;
				(Substr((cAliasSF3)->F3_CFO,1,1) > "4")  ) .And. !Empty((cAliasSF3)->F3_DTCANC) .And. (cFormul$"S ")
			If lQuery
				aadd(aRecSF3,(cAliasSF3)->SF3RECNO)
			Else
				aadd(aRecSF3,RecNo())
			EndIf
		EndIf
		dbSelectArea(cAliasSF3)
		dbSkip()
	EndDo

	If lQuery
		dbSelectArea(cAliasSF3)
		dbCloseArea()
		dbSelectArea("SF3")
	EndIf

	If (cPaisLoc=="BRA" .And. lIndicSFT)
		//Tratamento de recuperacao de registros deletados do SFT
		dbSelectArea("SFT")
		dbSetOrder(1)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				cAliasSFT := "MaFisAtuSFT"
				lQuery    := .T.
				cQuery := "SELECT FT_FILIAL, FT_TIPOMOV,FT_NFISCAL,FT_SERIE,FT_CLIEFOR,FT_LOJA,"
				cQuery += "FT_CFOP,FT_FORMUL,FT_DTCANC, R_E_C_N_O_ SFTRECNO "
				cQuery += "FROM "+RetSqlName("SFT")+" SFT "
				cQuery += "WHERE SFT.FT_FILIAL='"+xFilial("SFT")+"' AND "
				cQuery += "SFT.FT_TIPOMOV IN ('E','S') AND "				
				cQuery += "SFT.FT_SERIE='"+cSerie+"' AND "
				cQuery += "SFT.FT_NFISCAL='"+cNumNF+"' AND "
				If !(cTpOper=="S".Or.cFormul=="S")
					cQuery += "SFT.FT_CLIEFOR='"+cCliFor+"' AND "
					cQuery += "SFT.FT_LOJA='"+cLoja+"' AND "
				EndIf
				cQuery += "SFT.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(SFT->(IndexKey()))
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFT)
				TcSetField(cAliasSFT,"FT_DTCANC","D",8,0)
			Else
		#ENDIF
				MsSeek(xFilial("SFT")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".Or.cFormul=="S"),cCliFor+cLoja,""))
		#IFDEF TOP
			EndIf
		#ENDIF

		While (!Eof().And. (cAliasSFT)->FT_FILIAL == xFilial("SFT") .And.;
			(cAliasSFT)->FT_NFISCAL == cNumNF .And.;
			(cAliasSFT)->FT_SERIE == cSerie .And.;
			IIf(cTpOper=="S".Or.cFormul=="S",.T.,(cAliasSFT)->FT_CLIEFOR == cCliFor .And.;
			(cAliasSFT)->FT_LOJA == cLoja) )
			If	(((cAliasSFT)->FT_TIPOMOV=="E" .And. (cAliasSFT)->FT_FORMUL == "S") .Or.;
				(cAliasSFT)->FT_TIPOMOV=="S") .And. !Empty((cAliasSFT)->FT_DTCANC)
				If lQuery
					aadd(aRecSFT,(cAliasSFT)->SFTRECNO)
				Else
					aadd(aRecSFT,RecNo())
				EndIf
			EndIf
			dbSelectArea(cAliasSFT)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSFT)
			dbCloseArea()
			dbSelectArea("SFT")
		EndIf
	EndIf
	If (cPaisLoc=="BRA" .And. aDic[AI_CD2])
		//Tratamento de recuperacao de registros deletados do CD2
		dbSelectArea("CD2")
		dbSetOrder(2)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				cAliasCD2 := "MaFisAtuCD2"
				lQuery    := .T.
				cQuery := "SELECT CD2_FILIAL,CD2_TPMOV,CD2_DOC,CD2_SERIE,CD2_CODCLI,CD2_LOJCLI,CD2_CODFOR,CD2_LOJFOR,R_E_C_N_O_ CD2RECNO "
				cQuery += "FROM "+RetSqlName("CD2")+" CD2 "
				cQuery += "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
				cQuery += "CD2.CD2_SERIE='"+cSerie+"' AND "
				cQuery += "CD2.CD2_DOC='"+cNumNF+"' AND "
				cQuery += "CD2.CD2_TPMOV='"+cTpOper+"' AND "
				If (cTpOper=="E" .And. !aNfCab[NF_TIPONF]$"DB")
					If !cFormul=="S"
					cQuery += "CD2.CD2_CODFOR='"+cCliFor+"' AND "
					cQuery += "CD2.CD2_LOJFOR='"+cLoja+"' AND "
					EndIf
				EndIf
				If aPos[FP_CD2_FORMU] .And. cFormul=="S"
					cQuery += "CD2.CD2_FORMU='S' AND "
				EndIf
				cQuery += "CD2.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(CD2->(IndexKey()))
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCD2)
			Else
		#ENDIF
				MsSeek(xFilial("CD2")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".Or.cFormul=="S"),cCliFor+cLoja,""))
		#IFDEF TOP
			EndIf
		#ENDIF
		While (!Eof() .And.;
			(cAliasCD2)->CD2_FILIAL == xFilial("CD2") .And.;
			(cAliasCD2)->CD2_TPMOV  == cTpOper	.And.;
			(cAliasCD2)->CD2_DOC    == cNumNF  .And.;
			(cAliasCD2)->CD2_SERIE  == cSerie  .And.;
			IIf(cTpOper=="S" .Or. (cTpOper=="E" .And. aNfCab[NF_TIPONF]$"DB") .Or. cFormul=="S",.T.,(cAliasCD2)->CD2_CODFOR == cCliFor .And. (cAliasCD2)->CD2_LOJFOR == cLoja))

			If lQuery
				CD2->(dbGoto((cAliasCD2)->CD2RECNO))
			EndIf

			RecLock("CD2")
			dbdelete()
			MsUnLock()

			dbSelectArea(cAliasCD2)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasCD2)
			dbCloseArea()
			dbSelectArea("CD2")
		EndIf
	EndIf
	//PE - ICMS ST e Difal menor que R$ 1
	If aPE[PE_MAZVSTDF] .And. cFunOrig <> "MATA930" .And. (aNFCab[NF_UFORIGEM] <> aNFCab[NF_UFDEST]) .And.;
	((aNfCab[NF_VALSOL] < 1 .And. aNfCab[NF_VALSOL] > 0) .Or. (aNfCab[NF_DIFAL] < 1 .And. aNfCab[NF_DIFAL] > 0))
		ExecBlock("MAZVSTDF",.F.,.F.,{aNFCab[NF_UFDEST],aNfCab[NF_VALSOL],aNfCab[NF_DIFAL],aNFItem})
	Endif
	// Grava arquivo de Livros Fiscais (SF3)
	aLivro := aNFCab[NF_LIVRO]
	aFixos := xFisAFixos()
	lObserv:= .F.

	If "MATA143" $ Upper(Funname()) .And. cpaisLoc=="ARG"
		nTaxaSF3:= MaFisRet(,'NF_TXMOEDA')
		nMoedaSF3:=MaFisRet(,'NF_MOEDA')
	EndIf
	If cPaisLoc=="BRA"
		AEval(aLivro,{ |x| (nVlrTotal+=IIf(x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11]+x[27]>0,x[3]+x[4]+x[5]+x[6]+x[7]+x[9]+x[10]+x[11]+x[27],0)),((lObserv := IIf(!Empty(x[24]),.T.,lObserv)))})
	Else
		If Len(aLivro) > 0
			aLivro:=Adel(aLivro,1)
			aLivro:=aSize(aLivro,Len(aLivro)-1)
			nVlrTotal:=Len(aLivro)
		Endif
	Endif

	If nVlrTotal > 0.00 .Or. lObserv
		//Exclui os registros cancelados que serao reaproveitados em outro
		//documento fiscal.
		For nZ := 1 To Len(aRecSFT)
			//Exclui as tabelas de complementos por item do Sped
			If lSped
				M926DlSped(2,SFT->FT_NFISCAL,SFT->FT_SERIE,SFT->FT_CLIEFOR,SFT->FT_LOJA,SFT->FT_TIPOMOV,SFT->FT_ITEM,SFT->FT_PRODUTO)
			Endif
			SFT->(MsGoto(aRecSFT[nZ]))
			RecLock("SFT",.F.)

			If aPos[FP_FT_TAFKEY]
				SFT->FT_TAFKEY	:= ""
			EndIf

			SFT->(dbDelete())
			MsUnLock()
		Next nZ
		// Coloca os lancamentos fiscais em ordem de CFO e CFO Extendido
		If cPaisLoc=="BRA"
			Asort(aLivro,,,{|x,y| (x[1]+x[31])<(y[1]+y[31])})
		Endif

		For nX := 1 To Len(aLivro)
			If !Empty(aLivro[nX][1]) .Or. cPaisLoc <> "BRA"
				// Recupera os registros cancelados
				If nX <= Len(aRecSF3)
					SF3->(MsGoto(aRecSF3[nX]))
					RecLock("SF3",.F.)
				Else
					RecLock("SF3",.T.)
				EndIf

				For nY := 1 to Len(aFixos)
					If SF3->(FieldPos(aFixos[nY][1])) > 0 .And. aLivro[nX][nY] <> Nil
						If cPaisLoc <> "BRA" .And. ValType(aLivro[nX][nY]) == "N" .And. Subs(aFixos[nY][1],1,6) $ "F3_VAL|F3_BAS|F3_RET|F3_DES"
							If "MATA143" $ Upper(Funname()) .And. cpaisLoc=="ARG" .And. MaFisRet(,'NF_MOEDA')<>1
								FieldPut(FieldPos(aFixos[nY][1]),Round(xMoeda(aLivro[nX][nY],nMoedaSF3,1,,,nTaxaSF3),MsDecimais(1)))
							Else
								FieldPut(FieldPos(aFixos[nY][1]),Round(aLivro[nX][nY],MsDecimais(1)))
							EndIf
						Else
							FieldPut(FieldPos(aFixos[nY][1]),aLivro[nX][nY])
						EndIf
						//TRATAMENTO EXPECIFICO PARA LOCALIZADO PERU
						// Quando o TES for referente ao imposto do IGV, o valor do IPM, o
						// qual é uma porcentagem do IGV,o valor da base, aliquota e valor do
						// imposto é gravado nos campos _BASIMP3, _ALQIMP3 e VALIMP3.
						// O valor da base é a mesma utilizada para o cálculo do IGV.
						// O valor da alíqutoa é proveniente de um paramêtro chamado
						// MV_ALQIPM.
						// O valor do imposto é a multiplicação da base pelo valor da aliquota
						// NO CASO ABAIXO O VALOR DA BASE REFERENTE AO CáLCULO DO IGV é RECUPE-
						// RADA PARA QUE POSTERIOREMENTE SEJAM GRAVADOS NOS VAMPOS F3_BASIMP3,
						// F3_ALQIMP3 E F3_VALIMP3 OS VALORES DA BASE, ALIQUOTA E VALOR DE IM-
						// POSTO REFERENTE AO IPM.
						If cPaisLoc $ "PER"
							alAreaX := SFC->(GetArea())
							alAreaY := GetArea()
							nPosTesX := aScan(aFixos,{|x| x[1] == "F3_TES"})
							DbSelectArea("SFC")
							DbSetOrder(2)
							If MsSeek(xFilial("SFC")+aLivro[nX][nPosTesX]+"IGV")
								If Alltrim(aFixos[nY][1]) $ "F3_BASIMP1"
									nlBsIGVSF3 := aLivro[nX][nY]
								EndIf
							EndIf
							RestArea(alAreaX)
							RestArea(alAreaY)
						EndIf
					EndIf
				Next nY
				//TRATAMENTO EXPECIFICO PARA LOCALIZADO PERU
				// Quando o TES for referente ao imposto do IGV, o valor do IPM, o
				// qual é uma porcentagem do IGV,o valor da base, aliquota e valor do
				// imposto é gravado nos campos _BASIMP3, _ALQIMP3 e VALIMP3.
				// O valor da base é a mesma utilizada para o cálculo do IGV.
				// O valor da alíqutoa é proveniente de um paramêtro chamado
				// MV_ALQIPM.
				// O valor do imposto é a multiplicação da base pelo valor da aliquota
				// No caso abaixo os valorres da base, aliquota e valor de imposto são
				// gravados nos campos F3_BASIMP3, F3_ALQIMP3 e F3_VALIMP3 referente ao
				// IPM.
				If cPaisLoc $ "PER" .And. nlBsIGVSF3 > 0
					alAreaX := GetArea()
					SF3->F3_BASIMP3  := nlBsIGVSF3
					SF3->F3_ALQIMP3	 := aSX6[MV_ALQIPM]
					SF3->F3_VALIMP3	 := nlBsIGVSF3 * (aSX6[MV_ALQIPM]/100)
					nlBsIGVSF3 := 0
					RestArea(alAreaX)
				EndIf
				SF3->F3_FILIAL	:= xFilial("SF3")
				SF3->F3_ENTRADA	:= IIF(Empty(dEntrada),dDatabase,dEntrada)
				SF3->F3_NFISCAL	:= cNumNF
				SerieNfId("SF3",1,"F3_SERIE",,,, cSerie )
				SF3->F3_CLIEFOR	:= cCliFor
				SF3->F3_LOJA	:= cLoja
				SF3->F3_CLIENT 	:= aNFCab[NF_CLIENT]
				SF3->F3_LOJENT	:= aNFCab[NF_LOJENT]
				SF3->F3_PDV     := cPDV

				If Len(aPos) >= FP_F3_SERSAT .AND. aPos[FP_F3_SERSAT]
					SF3->F3_SERSAT     := aNFCab[NF_SERSAT]  // Campo da Série para o CF-e SAT
				EndIf

				// Antes de passar o valor para o campo, verifico se a variavel esta preenchida. Caso esteja, significa que o campo continha este valor na linha que foi
				// deletada(D_E_L_E_T_ = *) e por isso, nesta nova linha o valor deverá ser mantido.
				If Alltrim(cCodSef) <> ""
				   SF3->F3_CODRSEF := cCodSef
				Endif
				If Alltrim(cCNAE) <> ""
					SF3->F3_CNAE := cCNAE
				Endif
				//aSX6[MV_ISSXMUN] Tribmum e Cnae CE1
				If aSX6[MV_ISSXMUN] 
					If aPos[FP_F3_CNAE]
						SF3->F3_CNAE 	:= Iif(Empty(cCNAE),aNfItem[nX][IT_CNAE],cCNAE)
					EndIf					
					If aPos[FP_F3_TRIBMUN]
						SF3->F3_TRIBMUN	:= aNfItem[nX][IT_TRIBMU]
					EndIf
				Endif
				If aSX6[MV_TMSUFPG] .And. !Empty(aNFCab[NF_PNF_UF]) .And. ("CTR"$AllTrim(aNFCab[NF_ESPECIE]).Or."NFST"$AllTrim(aNFCab[NF_ESPECIE]).Or."CTE"$AllTrim(aNFCab[NF_ESPECIE]).Or."RPS"$AllTrim(aNFCab[NF_ESPECIE]))
					SF3->F3_ESTADO := aNFCab[NF_PNF_UF]
				Else
					If aNFCab[NF_OPERNF] == "E" .And. !Empty(aNFCab[NF_UFCDEST]) .And. (AllTrim(aNFCab[NF_ESPECIE]) $ "CTR/CTE/CTA/CA/CTF" .Or. "NFST"$AllTrim(aNFCab[NF_ESPECIE]))
						SF3->F3_ESTADO := aNFCab[NF_UFCDEST]
					Else
						SF3->F3_ESTADO := IIF( cTpOper=="E" , aNFCab[NF_UFORIGEM] , aNFCab[NF_UFDEST] )
					Endif
				EndIf
				SF3->F3_EMISSAO	:= dDEmissao
				SF3->F3_FORMUL	:= IIF(cTpOper=="E".Or.cPaisLoc<>"BRA",cFormul," ")
				SF3->F3_ESPECIE	:= cEspecie
				SF3->F3_DTCANC	:= CTOD("")

				//Processamento do SIGALOJA
				If aSX6[MV_LJLVFIS] == 2 .And. cTpOper == "S"

					If Empty((cAliasReproc)->F2_PDV) .And. !Empty((cAliasReproc)->F2_NFCUPOM)
						lLegislacao := Iif( cPaisLoc == "BRA" .And. LjAnalisaLeg(43)[1] , aDic[AI_MDL] , .F. )

						aAreaSL1 := SL1->(GetArea())
						SL1->(dbSetOrder(2))
						SL1->(MsSeek(xFilial() + SubStr((cAliasReproc)->F2_NFCUPOM,1,3) + SubStr((cAliasReproc)->F2_NFCUPOM,4,6) ) )//Serie + Numero da Nota


						SF3->F3_OBSERV  := Iif( lLegislacao , "F - Simples Faturamento" , "CF/SERIE:" + SL1->L1_DOC + "/" + SerieNfId("SL1",2,"L1_SERIE") +  " ECF:" + SL1->L1_PDV )						
						SF3->F3_ESPECIE := (cAliasReproc)->F2_ESPECIE
						RestArea(aAreaSL1)
					Else
						
						cLjEspecie := Alltrim((cAliasReproc)->F2_ESPECIE)
						
						If cLjEspecie == "CF" .Or. cLjEspecie == "ECF"
							If Len(aLivro) > 0
								If aLivro[nX][LF_TIPO] <> "S"
									aLivro[nX][LF_TIPO] := "L"
									SF3->F3_TIPO := "L"
								Else
									SF3->F3_OBSERV := "NOTA FISCAL DE SERVICO"
								EndIf
								SF3->F3_PDV	   := (cAliasReproc)->F2_PDV
								If aPos[FP_F3_ECF]
									SF3->F3_ECF := "1"
								Endif
							EndIf
							If LjAnalisaLeg(18)[1]
								SF3->F3_ESPECIE := "ECF"
							Endif
						EndIf
						
						If (cLjEspecie == "SATCE" .Or. cLjEspecie == "NFCE") .And. (Len(aLivro) > 0)								
							SF3->F3_PDV	   := (cAliasReproc)->F2_PDV
						EndIf
					EndIf
				EndIf
				//
				If Type("l920Auto") == "L" .And. !l920Auto
					SF3->F3_DOCOR := If(lLote,c920NfFim,SF3->F3_DOCOR)
					SF3->F3_TIPO  := If(lLote,"L",SF3->F3_TIPO)
				EndIf
				//Campos da Nota Fiscal Eletronica de Sao Paulo
				If lNFEletr
					SF3->F3_NFELETR	:= aNFEletr[01]
					SF3->F3_EMINFE	:= aNFEletr[02]
					SF3->F3_HORNFE	:= aNFEletr[03]
					SF3->F3_CODNFE	:= aNFEletr[04]
					SF3->F3_CREDNFE	:= aNFEletr[05]
					If aPos[FP_F3_NUMRPS]
						SF3->F3_NUMRPS	:= aNFEletr[06]
					Endif
				Endif
				//Campos da NFe Argentina
				If lNFEArg
					SF3->F3_TPVENT 	:= cTPVent
					SF3->F3_CAE 	:= cCAE
					SF3->F3_VCTOCAE	:= dDtCAE
				Endif

				//Declaracao das variaveis para Algoritmo MD5 Cat97
				cCNPJM5	 :=	Repl("0",TamSx3("A1_CGC")[1]-Len(Alltrim(SA1->A1_CGC)))+AllTrim(SA1->A1_CGC)
				cNumNfM5 :=	Repl("0",TamSx3("F3_NFISCAL")[1]-Len(AllTrim(SF3->F3_NFISCAL)))+AllTrim(SF3->F3_NFISCAL)
				cChaveNf :=	SF3->(DToS(F3_ENTRADA)+F3_NFISCAL+F3_SERIE+F3_CLIEFOR+F3_LOJA)
				//Algoritmo MD5 Cat97
				cAutDig1 :=	cCNPJM5+cNumNfM5+StrTran(StrZero(SF3->F3_VALCONT, 13, 2), ".", "")
				cAutDig1 +=	StrTran(StrZero(SF3->F3_BASEICM, 13, 2), ".", "")+StrTran(StrZero(SF3->F3_VALICM, 13, 2), ".", "")

				If aPos[FP_F3_MDCAT79]
					SF3->F3_MDCAT79 := Md5(cAutDig1)
				EndIf
				//Credito Presumido Art. 6 Decreto n28.247
				If aPos[FP_F3_CRPREPE]
					SF3->F3_CRPREPE	:= aNfCab[NF_CRPREPE]
				Endif
				//Credito Presumido Art. 6 Decreto n28.247
				If aPos[FP_F3_CREDPRE]
					SF3->F3_CREDPRE	:=	aNfCab[NF_CREDPRE]
				Endif
				//Percentual e Valor do incentivo prod.leite artigo 207-B RICMS-MG
				If aPos[FP_F3_VLINCMG]
					SF3->F3_VLINCMG	:=	aNfCab [NF_VLINCMG]
				EndIf
				// FECOP RN e FECP-MG - nao sao necessario pois ja ha tratamento dinamico dos campos
				//REINTEGRA
				If aPos[FP_F3_VREINT]
					SF3->F3_VREINT	:=	aNfCab[NF_VREINT]
				EndIf
				If aPos[FP_F3_BSREIN]
					SF3->F3_BSREIN	:=	aNfCab[NF_BSREIN]
				EndIf
				//FECP-MT
				If aPos[FP_F3_VFECPMT]
					SF3->F3_VFECPMT	:=	aNfCab[NF_VFECPMT]
				EndIf
				If aPos[FP_F3_VFESTMT]
					SF3->F3_VFESTMT	:=	aNfCab[NF_VFESTMT]
				Endif
				//Campo da NF-e SPED
				If lChvNfe
					SF3->F3_CHVNFE := cChvNfe
				Endif
				//Campo da TPDP - PB
				If aPos[FP_F3_VALTPDP]
					SF3->F3_VALTPDP := aNfCab[NF_VALTPDP]
				Endif
				// Ponto de entrada para atualizar o livro fiscal
				If aPE[PE_MTA920L]
					ExecBlock("MTA920L",.F.,.F.)
				EndIf
				// Livro de ICMS - Ajuste SINEF 03/04 - DOU 08.04.04
				If cPaisLoc == "BRA"
					If !Empty(aLivro[nX][35]) .And. (aLivro[nX][LF_ISS_ISENICM] <> 0 .Or. aLivro[nX][LF_ISS_OUTRICM] <> 0)
						aSF3 := {}
						For nY := 1 To SF3->(FCount())
							aadd(aSF3,SF3->(FieldGet(nY)))
						Next nY
						RecLock("SF3",.T.)
						For nY := 1 To Len(aSF3)
							If !"_MSIDENT"$SF3->(FieldName(nY))
								FieldPut(nY,aSF3[nY])
							EndIf
						Next nY
						SF3->F3_TIPO    := "N"
						SF3->F3_ALIQICM := aLivro[nX][LF_ISS_ALIQICMS]
						SF3->F3_BASEICM := 0
						SF3->F3_VALICM  := 0
						SF3->F3_ISENICM := aLivro[nX][LF_ISS_ISENICM]
						SF3->F3_OUTRICM := aLivro[nX][LF_ISS_OUTRICM]
						SF3->F3_BASEIPI := 0
						SF3->F3_VALIPI  := 0
						SF3->F3_ISENIPI := aLivro[nX][LF_ISS_ISENIPI]
						SF3->F3_OUTRIPI := aLivro[nX][LF_ISS_OUTRIPI]
						SF3->F3_CODISS  := ""
						SF3->F3_OBSERV  := "NOTA FISCAL DE SERVICO"
						//Desconto Zona Franca de Manaus
						If aPos[FP_F3_DESCZFR]
							SF3->F3_DESCZFR := aLivro[nX][LF_DESCZFR]
						EndIf
						//Nota Fiscal Eletronica de Sao Paulo
						If lNFEletr
							SF3->F3_NFELETR	:= aNFEletr[01]
							SF3->F3_EMINFE	:= aNFEletr[02]
							SF3->F3_HORNFE	:= aNFEletr[03]
							SF3->F3_CODNFE	:= aNFEletr[04]
							SF3->F3_CREDNFE	:= aNFEletr[05]
							If aPos[FP_F3_NUMRPS]
								SF3->F3_NUMRPS	:= aNFEletr[06]
							Endif
						Endif
						// Ponto de entrada para atualizar o livro fiscal
						If aPE[PE_MTA920L]
							ExecBlock("MTA920L",.F.,.F.)
						EndIf
					EndIf
					IF aPos[FP_BASECPM] .And. 	aPos[FP_ALQCPM] .And. aPos[FP_VALCPM]
						SF3->F3_BASECPM	:= aLivro[nX][LF_BASECPM]
						SF3->F3_ALQCPM	:= aLivro[nX][LF_ALQCPM]
						SF3->F3_VALCPM	:= aLivro[nX][LF_VALCPM]
					EndIf
					IF aPos[FP_BASEFMP] .And. 	aPos[FP_VALFMP] .And. aPos[FP_ALQFMP]
						SF3->F3_BASEFMP	:= aLivro[nX][LF_BASEFMP]
						SF3->F3_ALQFMP	:= aLivro[nX][LF_ALQFMP]
						SF3->F3_VALFMP	:= aLivro[nX][LF_VALFMP]
					EndIf
					If aPos[FP_VALFMD]
						SF3->F3_VALFMD = aLivro[nX][LF_VALFMD]
					EndIf
					IF aPos[FP_F3_BASNDES]
						SF3->F3_BASNDES	:= aLivro[nX][LF_BASNDES]
					EndIf
					If aPos[FP_F3_ICMNDES]
						SF3->F3_ICMNDES	:= aLivro[nX][LF_ICMNDES]
					EndIf
					If aPos[FP_F3_PRCMEDP]
						SF3->F3_PRCMEDP	:= aLivro[nX][LF_PRCMEDP]
					EndIf
					IF aPos[FP_F3_VALPEDG] 
						SF3->F3_VALPEDG	:= aLivro[nX][LF_VALPEDG]
					EndIf
					IF aPos[FP_F3_BASEINP] 
						SF3->F3_BASEINP	:= aLivro[nX][LF_BASEINP]
					EndIf
					IF aPos[FP_F3_PERCINP] 
						SF3->F3_PERCINP	:= aLivro[nX][LF_PERCINP]
					EndIf
					IF aPos[FP_F3_VALINP] 
						SF3->F3_VALINP	:= aLivro[nX][LF_VALINP]
					EndIf
				EndIf

				If cPaisLoc == "BRA" .And. lIndicSFT
					// Grava arquivo de Livros Fiscais (SFT)
					aWriteSFT := MaFisRelImp("MT100",{"SFT"})
					// Recupera os registros cancelados
					cItemNF	:= StrZero(0,TamSx3("D2_ITEM")[1],0)	// Inicializa o Item

					For nZ := 1 To Len(aNfItem)
						// Para o SIGALOJA a numeracao dos itens nao considera deletados
						If cFunOrig == "LOJA701"
							If !aNfItem[nZ][IT_DELETED]
								cItemNF := SomaIt(cItemNF)
							EndIf
						Else
							cItemNF := aNfItem[nZ][IT_ITEM]
						EndIf
						//Tratamento para ICMS-ST de transporte. Não deve possuir valor fiscal além do ICMS-ST.
						If aNFItem[nZ][IT_TS][TS_LFICM]=="Z" .And. aNFItem[nZ][IT_TS][TS_OBSSOL]=="5" .And. aNfItem[nZ][IT_VALSOL] > 0
							lIcmSTTran := .T.
						Endif

						If aNFCab[NF_OPERNF] == "S"
							dbSelectArea("SD2")
							dbSetOrder(3)
							MsSeek(xFilial("SD2")+cNumNF+cSerie+cCliFor+cLoja+aNfItem[nZ][IT_PRODUTO]+cItemNF)
							cCtaCont := SD2->D2_CONTA
						Else
							dbSelectArea("SD1")
							dbSetOrder(1)
							MsSeek(xFilial("SD1")+cNumNF+cSerie+cCliFor+cLoja+aNfItem[nZ][IT_PRODUTO]+cItemNF)
							cCtaCont := SD1->D1_CONTA
						EndIf
						//
						dbSelectArea("SFT")
						dbSetOrder(1)
						If (aNfItem[nZ][IT_LIVRO][LF_IDENT] == aLivro[nX][LF_IDENT]) .And. !aNfItem[nZ][IT_DELETED]
							RecLock("SFT",.T.)
							SFT->FT_FILIAL	:= xFilial("SFT")
							SFT->FT_TIPOMOV := cTpOper
							SFT->FT_EMISSAO	:= dDEmissao
							SFT->FT_ENTRADA	:= IIF(Empty(dEntrada),dDatabase,dEntrada)
							SFT->FT_NFISCAL	:= cNumNF
							SerieNfId("SFT",1,"FT_SERIE",,,, cSerie )
							SFT->FT_CLIEFOR	:= cCliFor
							SFT->FT_LOJA	:= cLoja
							SFT->FT_CLIENT 	:= aNFCab[NF_CLIENT]
							SFT->FT_LOJENT	:= aNFCab[NF_LOJENT]
							SFT->FT_PDV     := cPDV
							SFT->FT_IDENTF3	:=	aNfItem[nZ][IT_LIVRO][LF_IDENT]
							If aSX6[MV_TMSUFPG] .And. !Empty(aNFCab[NF_PNF_UF]) .And. (AllTrim(aNFCab[NF_ESPECIE]) $ "CTR/CTE" .Or."NFST"$AllTrim(aNFCab[NF_ESPECIE]))
								SFT->FT_ESTADO	:= aNFCab[NF_PNF_UF]
							Else
								If aNFCab[NF_OPERNF] == "E" .And. !Empty(aNFCab[NF_UFCDEST]) .And. (AllTrim(aNFCab[NF_ESPECIE]) $ "CTR/CTE/CTA/CA/CTF" .Or. "NFST"$AllTrim(aNFCab[NF_ESPECIE]))
									SFT->FT_ESTADO := aNFCab[NF_UFCDEST]
								Else
									SFT->FT_ESTADO	:= IIF( cTpOper == "E" , aNFCab[NF_UFORIGEM] , aNFCab[NF_UFDEST] )
								Endif
							EndIf
							SFT->FT_FORMUL	:=	IIF(cTpOper=="E".Or.cPaisLoc<>"BRA",cFormul," ")
							SFT->FT_ESPECIE	:=	cEspecie
							SFT->FT_DTCANC	:=	CTOD("")
							SFT->FT_TIPO	:=	aNfItem[nZ][IT_LIVRO][LF_TIPO]
							SFT->FT_POSIPI	:=	aNfItem[nZ][IT_LIVRO][LF_POSIPI]
							SFT->FT_CLASFIS	:=	aNfItem[nZ][IT_LIVRO][LF_CLASFIS]
							SFT->FT_CTIPI	:=	aNfItem[nZ][IT_LIVRO][LF_CTIPI]
							SFT->FT_ESTOQUE	:=	aNfItem[nZ][IT_LIVRO][LF_ESTOQUE]
							SFT->FT_DESPIPI	:=	aNfItem[nZ][IT_LIVRO][LF_DESPIPI]
							SFT->FT_ISENICM	:=	aNfItem[nZ][IT_LIVRO][LF_ISENICM]-aNfItem[nZ][IT_LIVRO][LF_ISENRET]
							SFT->FT_OUTRICM	:=	aNfItem[nZ][IT_LIVRO][LF_OUTRICM]-aNfItem[nZ][IT_LIVRO][LF_OUTRRET]
							SFT->FT_ICMSRET	:=	aNfItem[nZ][IT_LIVRO][LF_ICMSRET]
							SFT->FT_ITEMORI	:=	aNfItem[nZ][IT_LIVRO][LF_ITEMORI]
							SFT->FT_ALIQIPI	:=	aNfItem[nZ][IT_LIVRO][LF_ALIQIPI]
							SFT->FT_CONTA	:=	cCtaCont
							SFT->FT_VALINS	:=	aNfItem[nZ][IT_VALINS]
							SFT->FT_ALIQINS	:=	aNfItem[nZ][IT_ALIQINS]
							SFT->FT_BASEINS	:=	aNfItem[nZ][IT_BASEINS]
							SFT->FT_VALINS	:=	aNfItem[nZ][IT_VALINS]
							SFT->FT_ALIQIRR	:=	aNfItem[nZ][IT_ALIQIRR]
							SFT->FT_BASEIRR	:=	aNfItem[nZ][IT_BASEIRR]
							SFT->FT_SEGURO	:=	aNfItem[nZ][IT_SEGURO]
							SFT->FT_FRETE	:=	aNfItem[nZ][IT_FRETE]
							SFT->FT_PRODUTO	:=	aNfItem[nZ][IT_PRODUTO]
							SFT->FT_BASEIRR	:=	aNfItem[nZ][IT_BASEIRR]
							SFT->FT_ALIQIRR	:=	aNfItem[nZ][IT_ALIQIRR]
							SFT->FT_VALIRR	:=	aNfItem[nZ][IT_VALIRR]
							SFT->FT_BASEINS	:=	aNfItem[nZ][IT_BASEINS]
							SFT->FT_ALIQINS	:=	aNfItem[nZ][IT_ALIQINS]
							SFT->FT_VALINS	:=	aNfItem[nZ][IT_VALINS]
							SFT->FT_ITEM	:=	cItemNF
							SFT->FT_QUANT	:=	aNfItem[nZ][IT_QUANT]
							SFT->FT_PRCUNIT	:=	aNfItem[nZ][IT_PRCUNI]
							SFT->FT_TOTAL	:=	Iif(!lIcmSTTran,aNfItem[nZ][IT_VALMERC],0)
							SFT->FT_DESCONT	:=	aNfItem[nZ][IT_DESCONTO]
							SFT->FT_NFORI	:=	aNfItem[nZ][IT_NFORI]
							SerieNfId("SFT",1,"FT_SERORI",,,, aNfItem[nZ][IT_SERORI] )
							SFT->FT_PESO	:=	aNfItem[nZ][IT_PESO]
							//Armazenar margem
							If aPos[FP_FT_MARGEM]
								SFT->FT_MARGEM := aNfItem[nZ][IT_MARGEM]
							EndIf
							//PIS/PASEP Apuracao
							SFT->FT_BASEPIS := aNfItem[nZ][IT_BASEPS2]
							SFT->FT_ALIQPIS := aNfItem[nZ][IT_ALIQPS2]
							SFT->FT_VALPIS	:= aNfItem[nZ][IT_VALPS2]
							//COFINS Apuracao
							SFT->FT_BASECOF	:= aNfItem[nZ][IT_BASECF2]
							SFT->FT_ALIQCOF	:= aNfItem[nZ][IT_ALIQCF2]
							SFT->FT_VALCOF	:= aNfItem[nZ][IT_VALCF2]
							//CSLL Apuracao
							SFT->FT_BASECSL	:= 0
							SFT->FT_ALIQCSL	:= 0
							SFT->FT_VALCSL	:= 0
						
							//Nota Fiscal Eletronica de Sao Paulo
							If lNFEletr .And. ;
								aPos[FP_FT_NFELETR] .And.;
								aPos[FP_FT_EMINFE]  .And.;
								aPos[FP_FT_HORNFE]  .And.;
								aPos[FP_FT_CODNFE]  .And.;
								aPos[FP_FT_CREDNFE]
								SFT->FT_NFELETR	:= aNFEletr[01]
								SFT->FT_EMINFE	:= aNFEletr[02]
								SFT->FT_HORNFE	:= aNFEletr[03]
								SFT->FT_CODNFE	:= aNFEletr[04]
								SFT->FT_CREDNFE	:= aNFEletr[05]
								If aPos[FP_FT_NUMRPS]
									SFT->FT_NUMRPS	:= aNFEletr[06]
								Endif
							Endif
							
							If aPos[FP_FT_CSTPIS]
								SFT->FT_CSTPIS := aNfItem[nZ][IT_LIVRO][LF_CSTPIS]
							EndIf
							If aPos[FP_FT_CSTCOF]
								SFT->FT_CSTCOF := aNfItem[nZ][IT_LIVRO][LF_CSTCOF]
							EndIf
							If aPos[FP_FT_CODBCC]
								SFT->FT_CODBCC := aNfItem[nZ][IT_LIVRO][LF_CODBCC]
							EndIf
							If aPos[FP_FT_CV139]
								SFT->FT_CV139 := aNfItem[nZ][IT_CV139]
							EndIf
							If aPos[FP_FT_INDNTFR]
								SFT->FT_INDNTFR := aNfItem[nZ][IT_LIVRO][LF_INDNTFR]
							EndIf
							//Campo da NF-e SPED
							If lChvNfe
								SFT->FT_CHVNFE := cChvNfe
							Endif
							//Regime Especial de Substituicao Tributaria - MG
							If aPos[FP_FT_RGESPST]
								SFT->FT_RGESPST := aNfItem[nZ][IT_RGESPST]
							Endif
							//Fundersul - Mato Grosso do Sul
							If aPos[FP_FT_VALFDS]
								SFT->FT_VALFDS := aNfItem[nZ][IT_VALFDS]
							Endif
							If aPos[FP_FT_PRFDSUL]
								SFT->FT_PRFDSUL := aNfItem[nZ][IT_PRFDSUL]
							Endif
							If aPos[FP_FT_UFERMS]
								SFT->FT_UFERMS := aNfItem[nZ][IT_UFERMS]
							Endif
							//SENAR
							If aPos[FP_FT_BSSENAR]
								SFT->FT_BSSENAR := aNfItem[nZ][IT_BSSENAR]
							Endif
							If aPos[FP_FT_VLSENAR]
								SFT->FT_VLSENAR := aNfItem[nZ][IT_VLSENAR]
							Endif
							If aPos[FP_FT_ALSENAR]
								SFT->FT_ALSENAR := aNfItem[nZ][IT_ALSENAR]
							Endif
							//FETHAB - Mato Grosso
							If aPos[FP_FT_BSEFET]
								SFT->FT_BSEFET := aNfItem[nZ][IT_BASEFET]
							Endif
							If aPos[FP_FT_ALQFET]
								SFT->FT_ALQFET := aNfItem[nZ][IT_ALIQFET]
							Endif
							If aPos[FP_FT_VALFET]
								SFT->FT_VALFET := aNfItem[nZ][IT_VALFET]
							Endif
							//FABOV - Mato Grosso
							If aPos[FP_FT_BSEFAB]
								SFT->FT_BSEFAB := aNfItem[nZ][IT_BASEFAB]
							Endif
							If aPos[FP_FT_ALQFAB]
								SFT->FT_ALQFAB := aNfItem[nZ][IT_ALIQFAB]
							Endif
							If aPos[FP_FT_VALFAB]
								SFT->FT_VALFAB := aNfItem[nZ][IT_VALFAB]
							Endif
							//FACS - Mato Grosso
							If aPos[FP_FT_BSEFAC]
								SFT->FT_BSEFAC := aNfItem[nZ][IT_BASEFAC]
							Endif
							If aPos[FP_FT_ALQFAC]
								SFT->FT_ALQFAC := aNfItem[nZ][IT_ALIQFAC]
							Endif
							If aPos[FP_FT_VALFAC]
								SFT->FT_VALFAC := aNfItem[nZ][IT_VALFAC]
							Endif
							//FAMAD
							If aPos[FP_FT_BSEFMD]
								SFT->FT_BSEFMD := aNfItem[nZ][IT_BASEFMD]
							Endif
							If aPos[FP_FT_ALQFMD]
								SFT->FT_ALQFMD := aNfItem[nZ][IT_ALQFMD]
							Endif
							If aPos[FP_FT_VALFMD]
								SFT->FT_VALFMD := aNfItem[nZ][IT_VALFMD]
							Endif
							//CODIF - Codigo de autorizacao para operacoes com AEAC - Combustiveis
							If aPos[FP_FT_CODIF]
								SFT->FT_CODIF	:=	aNfItem[nZ][IT_CODIF]
							Endif
							If aPos[FP_FT_NORESP]
								SFT->FT_NORESP	:=	aNfItem[nZ][IT_NORESPE]
							EndIf
							//Preco Unitario utilizado para calculo da Substituição tributária para fabrixante de Cigarros
							If aPos[FP_FT_PRCUNIC]
								SFT->FT_PRCUNIC	:=	aNfItem[nZ][IT_PRCUNIC]
							EndIf
							//Coeficiente que foi utilizado para cálculo da Substituição Tributária do PIS para fabricante de cigarros.
							If aPos[FP_FT_COEPSST]
								SFT->FT_COEPSST	:=	aNfItem[nZ][IT_COEPSST]
							EndIf
							//Coeficiente que foi utilizado para cálculo da Substituição Tributária da COFINS para fabricante de cigarros.
							If aPos[FP_FT_COECFST]
								SFT->FT_COECFST	:=	aNfItem[nZ][IT_COECFST]
							EndIf
							If aPos[FP_FT_AGREG]
								SFT->FT_AGREG	:=	aNFItem[nZ][IT_TS][TS_AGREG]
							EndIf
							If aPos[FP_FT_DESCICM]
								SFT->FT_DESCICM	:=	aNfItem[nZ][IT_DEDICM]
							EndIf
							//Credito Presumido Simples Nacional - SC
							If aPos[FP_FT_CRPRSIM]
								SFT->FT_CRPRSIM	:=	aNfItem[nZ][IT_LIVRO][LF_CRPRSIM]
							Endif
							//Credito Presumido
							If aPos[FP_FT_CRDPRES]
								SFT->FT_CRDPRES	:=	aNfItem[nZ][IT_LIVRO][LF_CRDPRES]
							Endif
							//Credito Presumido - PR
							If aPos[FP_FT_CRPREPR]
								SFT->FT_CRPREPR	:=	aNfItem[nZ][IT_LIVRO][LF_CRPREPR]
							Endif
							//Cred. Presumido-art.631-A do RICMS/2008
							If aPos[FP_FT_CPRESPR]
								SFT->FT_CPRESPR	:=	aNfItem[nZ][IT_LIVRO][LF_CPRESPR]
							Endif
							//Cred. Presumido-Decreto 52.586 de 28.12.2007
							If aPos[FP_FT_CRPRESP]
								SFT->FT_CRPRESP	:=	aNfItem[nZ][IT_LIVRO][LF_CRPRESP]
							Endif
							//Cred. Presumido-Decreto 52.586 de 28.12.2007
							If aPos[FP_FT_CREDPRE]
								SFT->FT_CREDPRE	:=	aNfItem[nZ][IT_LIVRO][LF_CREDPRE]
							Endif
							//Cred. Outotgado SP -Decreto 56.018 de 16.07.2010
							If aPos[FP_FT_CROUTSP]
								SFT->FT_CROUTSP	:=	aNfItem[nZ][IT_LIVRO][LF_CROUTSP]
							Endif
							//Credito Outorgado - GO Inc.III, Art 11 Anexo IX - RCTE-GO/97
							If aPos[FP_FT_CROUTGO]
								SFT->FT_CROUTGO	:=	aNfItem[nZ][IT_LIVRO][LF_CROUTGO]
							Endif
							//Credito Presumido - RO
							If aPos[FP_FT_CRPRERO]
								SFT->FT_CRPRERO	:=	aNfItem[nZ][IT_LIVRO][LF_CRDPRES]
							Endif
							//Credito Presumido Art.39 Anexo IV- RO
							If aPos[FP_FT_CRPRRON]
								SFT->FT_CRPRRON	:=	aNfItem[nZ][IT_LIVRO][LF_CRPRERO]
							Endif
							//Credito Presumido - Art. 6 Decreto  n28.247
							If aPos[FP_FT_CRPREPE]
								SFT->FT_CRPREPE	:=	aNfItem[nZ][IT_LIVRO][LF_CRPREPE]
							Endif
							// PRODEPE
							If aPos[FP_FT_CPPRODE]
								SFT->FT_CPPRODE	:=	aNfItem[nZ][IT_LIVRO][LF_CPPRODE]
							Endif
							If aPos[FP_FT_TPPRODE]
								SFT->FT_TPPRODE	:=	aNfItem[nZ][IT_LIVRO][LF_TPPRODE]
							Endif
							//Antecipacao Tribut. ICMS
							If aPos[FP_FT_ANTICMS]
								SFT->FT_ANTICMS	:=	aNfItem[nZ][IT_LIVRO][LF_ANTICMS]
							Endif
							//Valor Antecipacao ICMS
							If aPos[FP_FT_VALANTI]
								SFT->FT_VALANTI	:=	aNfItem[nZ][IT_LIVRO][LF_VALANTI]
							Endif
							//Valor do FECP
							If aPos[FP_FT_ALQFECP]
								If aNfItem[nZ][IT_ALIQFECP] > 0
									SFT->FT_ALQFECP	:=	aNfItem[nZ][IT_ALIQFECP]
								Elseif  aNfItem[nZ][IT_ALFCST] > 0
									SFT->FT_ALQFECP	:=	aNfItem[nZ][IT_ALFCST]
								Elseif  aNfItem[nZ][IT_ALFCCMP] > 0
									SFT->FT_ALQFECP	:=	aNfItem[nZ][IT_ALFCCMP]
								Endif
							Endif
							If aPos[FP_FT_VALFECP]
								SFT->FT_VALFECP	:=	aNfItem[nZ][IT_VALFECP]
							Endif
							If aPos[FP_FT_VFECPST]
								SFT->FT_VFECPST	:=	aNfItem[nZ][IT_VFECPST]
							Endif
							//Valor do FECOP RN
							If aPos[FP_FT_ALFECRN]
								SFT->FT_ALFECRN	:=	aNfItem[nZ][IT_ALFECRN]
							Endif
							If aPos[FP_FT_VFECPRN]
								SFT->FT_VFECPRN	:=	aNfItem[nZ][IT_VFECPRN]
							Endif
							If aPos[FP_FT_VFESTRN]
								SFT->FT_VFESTRN	:=	aNfItem[nZ][IT_VFESTRN]
							Endif
							//Valor do FECP-MG
							If aPos[FP_FT_ALFECMG]
								SFT->FT_ALFECMG	:=	aNfItem[nZ][IT_ALFECMG]
							Endif
							If aPos[FP_FT_VFECPMG]
								SFT->FT_VFECPMG	:=	aNfItem[nZ][IT_VFECPMG]
							Endif
							If aPos[FP_FT_VFESTMG]
								SFT->FT_VFESTMG	:=	aNfItem[nZ][IT_VFESTMG]
							Endif
							//Valor do FECP-MT
							If aPos[FP_FT_ALFECMT]
								SFT->FT_ALFECMT	:=	aNfItem[nZ][IT_ALFECMT]
							Endif
							If aPos[FP_FT_VFECPMT]
								SFT->FT_VFECPMT	:=	aNfItem[nZ][IT_VFECPMT]
							Endif
							If aPos[FP_FT_VFESTMT]
								SFT->FT_VFESTMT	:=	aNfItem[nZ][IT_VFESTMT]
							Endif
							//Valor de Reintegra
							If aPos[FP_FT_VREINT]
								SFT->FT_VREINT	:=	aNfItem[nZ][IT_LIVRO][LF_VREINT]
							Endif
							If aPos[FP_FT_BSREIN]
								SFT->FT_BSREIN	:=	aNfItem[nZ][IT_LIVRO][LF_BSREIN]
							Endif
							//DIAT-SC
							If aPos[FP_FT_B1DIAT]
								SFT->FT_B1DIAT	:= aNfItem[nZ][IT_B1DIAT]
							Endif
							If aPos[FP_FT_DESCTOT]
								SFT->FT_DESCTOT	:= aNfItem[nZ][IT_DESCTOT]
							Endif
							If aPos[FP_FT_ACRESCI]
								SFT->FT_ACRESCI	:= aNfItem[nZ][IT_ACRESCI]
							Endif

							If Len(aPos) >= FP_FT_SERSAT .AND.  aPos[FP_FT_SERSAT]
								SFT->FT_SERSAT	:= aNFCab[NF_SERSAT] // Campo da Série CF-e SAT
							Endif

							For nY := 1 to Len(aWriteSFT)
								If !(AllTrim (aWriteSFT[nY][2])$"FT_ISENICM/FT_OUTRICM/FT_ICMSRET/FT_FORMUL")	//SAO GRAVADOS ACIMA
									FieldPut(FieldPos(aWriteSFT[nY][2]),MaFisRet(nZ,aWriteSFT[nY][3]))
								EndIf
							Next nY

							//Valor do FUMACOP
							If aPos[FP_FT_ALQFUM]
								SFT->FT_ALQFUM	:=	aNfItem[nZ][IT_ALIQFUM]
							Endif
							If aPos[FP_FT_VALFUM]
								SFT->FT_VALFUM	:=	aNfItem[nZ][IT_VALFUM]
							Endif
							//ICMS frete autonomo - Embarcador
							If aPos[FP_FT_BASETST] .And. aPos[FP_FT_ALIQTST] .And. aPos[FP_FT_VALTST] .And. aNfCab[NF_RECFAUT] <> "2"
								SFT->FT_BASETST	:= aNfItem[nZ][IT_BASETST]
								SFT->FT_ALIQTST	:= aNfItem[nZ][IT_ALIQTST]
								SFT->FT_VALTST	:= aNfItem[nZ][IT_VALTST]
							Endif
							//Valor da aliquota de ICMS Solidario
							If aPos[FP_FT_ALIQSOL]
								If aNfItem[nZ][IT_LIVRO][LF_ICMSRET] > 0
									SFT->FT_ALIQSOL	:=	aNfItem[nZ][IT_ALIQSOL]
								Else
									SFT->FT_ALIQSOL	:= 0
								EndIf
							Endif
							//Pautas
							If aPos[FP_FT_PAUTST]
								SFT->FT_PAUTST	:=	aNfItem[nZ][IT_PAUTST]
							Endif
							If aPos[FP_FT_PAUTIC]
								SFT->FT_PAUTIC	:=	aNfItem[nZ][IT_PRD][SB_VLR_ICM]
							Endif
							If aPos[FP_FT_PAUTIPI]
								SFT->FT_PAUTIPI	:=	aNfItem[nZ][IT_PAUTIPI]
							Endif
							// Verifica se existe excecao fiscal para pauta do PIS
							If (cAliasProd)->(MsSeek(xFilial(cAliasProd)+aNfItem[nZ][IT_PRODUTO])) .And. cPaisLoc=="BRA"
								nPautaPIS := aNfItem[nZ][IT_PRD][SB_VLR_PIS]
								nPautaCOF := aNfItem[nZ][IT_PRD][SB_VLR_COF]
							Endif
							If aPos[FP_FT_PAUTPIS] .And. aNFItem[nZ][IT_PAUTAPS]
								If !Empty(aNfItem[nZ][IT_EXCECAO]) .And. !Empty(aNfItem[nZ][IT_EXCECAO][10])
									SFT->FT_PAUTPIS	:= aNfItem[nZ][IT_EXCECAO][10]
								Else
									SFT->FT_PAUTPIS	:=  nPautaPis
								EndIf
							Endif
							// Verifica se existe excecao fiscal para pauta do COFINS
							If aPos[FP_FT_PAUTCOF] .And. aNFItem[nZ][IT_PAUTACF]
								If !Empty(aNfItem[nZ][IT_EXCECAO]) .And. !Empty(aNfItem[nZ][IT_EXCECAO][11])
									SFT->FT_PAUTCOF	:= aNfItem[nZ][IT_EXCECAO][11]
								Else
									SFT->FT_PAUTCOF	:= nPautaCof
								EndIf
							Endif
							If aPos[FP_FT_CSTISS]
								SFT->FT_CSTISS	:= aNfItem[nZ][IT_LIVRO][LF_CSTISS]
							Endif
							//Percentual da reducao de base - decreto 43.080/2002 do RICMS-MG
							If aPos[FP_FT_PR43080]
								SFT->FT_PR43080	:= aNfItem[nZ][IT_PR43080]
							Endif
							//Valor do desconto - Decreto 43.080/2002 do RICMS-MG
							If aPos[FP_FT_DS43080]
								SFT->FT_DS43080:= aNfItem[nZ][IT_LIVRO][LF_DS43080]
							Endif
							If aPos[FP_FT_DESCZFR]
								SFT->FT_DESCZFR	:= aNfItem[nZ][IT_LIVRO][LF_DESCZFR]
							Endif
							//Incentivo à produção e à industrialização do leite
							If aPos[FP_FT_VLINCMG]
								SFT->FT_VLINCMG	:=	aNfItem[nZ][IT_VLINCMG]
							Endif
							If aPos[FP_FT_PRINCMG]
								SFT->FT_PRINCMG	:=	aNfItem[nZ][IT_PRINCMG]
							Endif
							//Aliquota Majorada da COFINS
							If aPos[FP_FT_MALQCOF] .And. aPos[FP_FT_MVALCOF]
								SFT->FT_MVALCOF := aNfItem[nZ][IT_LIVRO][LF_VALCMAJ]
								SFT->FT_MALQCOF := aNfItem[nZ][IT_LIVRO][LF_ALQCMAJ]
							EndIf
							//Aliquota Majorada da PIS
							If aPos[FP_FT_MALQPIS] .And. aPos[FP_FT_MVALPIS]
								SFT->FT_MVALPIS := aNfItem[nZ][IT_LIVRO][LF_VALPMAJ]
								SFT->FT_MALQPIS := aNfItem[nZ][IT_LIVRO][LF_ALQPMAJ]							
							EndIf
							//MV_ISSXMUN Tribmum e Cnae preenchidos na CE1
							If aPos[FP_FT_CNAE]
								SFT->FT_CNAE	:= aNfItem[nZ][IT_CNAE]								
							Endif
							If aPos[FP_FT_TRIBMUN]
								SFT->FT_TRIBMUN	:= aNfItem[nZ][IT_TRIBMU]
							EndIf													
							//CPRB
							If aPos[FP_FT_ALIQCPB]
								SFT->FT_ATIVCPB	:= aNfItem[nZ][IT_PRD][SB_CODATIV]
							Endif
							If aPos[FP_FT_BASECPB] .And. aPos[FP_FT_VALCPB] .And. aPos[FP_FT_ALIQCPB]
								SFT->FT_BASECPB := aNfItem[nZ][IT_LIVRO][LF_BASECPB]
								SFT->FT_VALCPB  := aNfItem[nZ][IT_LIVRO][LF_VALCPB]
								SFT->FT_ALIQCPB := aNfItem[nZ][IT_LIVRO][LF_ALIQCPB]
							Endif
							If aPos[FP_FT_BASFUND] .And. aPos[FP_FT_VALFUND] .And. aPos[FP_FT_VALFUND]
                                SFT->FT_BASFUND := aNfItem[nZ][IT_BASFUND]
                                SFT->FT_ALIFUND := aNfItem[nZ][IT_ALIFUND]
                                SFT->FT_VALFUND := aNfItem[nZ][IT_VALFUND]
                         Endif
							If aPos[FP_FT_BASIMA]
								SFT->FT_BASIMA := aNfItem[nZ][IT_BASIMA]
							Endif
							If aPos[FP_FT_BASFASE]
								SFT->FT_BASFASE := aNfItem[nZ][IT_BASFASE]
							Endif

							If aPos[FP_FT_VOPDIF]
							     SFT->FT_VOPDIF := aNfItem[nZ][IT_VOPDIF]
							EndIf     
							
							If aPos[FP_FT_ICMSDIF]
                              SFT->FT_ICMSDIF := aNfItem[nZ][IT_ICMSDIF]
                        EndIf 
							
							//Processamento do SIGALOJA
							If aSX6[MV_LJLVFIS] == 2 .And. cTpOper == "S"

								If Empty((cAliasReproc)->F2_PDV) .And. !Empty((cAliasReproc)->F2_NFCUPOM)

									lLegislacao := Iif( cPaisLoc == "BRA" .And. LjAnalisaLeg(43)[1] , aDic[AI_MDL] , .F. )

									aAreaSL1 := SL1->(GetArea())
									SL1->(dbSetOrder(2))
									SL1->(MsSeek(xFilial() + SubStr((cAliasReproc)->F2_NFCUPOM,1,3) + SubStr((cAliasReproc)->F2_NFCUPOM,4,6) ) )//Serie + Numero da Nota


									SFT->FT_OBSERV  := Iif( lLegislacao , "F - Simples Faturamento" , "CF/SERIE:" + SL1->L1_DOC + "/" + SL1->L1_SERIE +  " ECF:" + SL1->L1_PDV )
									SFT->FT_ESPECIE := (cAliasReproc)->F2_ESPECIE
									RestArea(aAreaSL1)
								Else
									cLjEspecie := Alltrim((cAliasReproc)->F2_ESPECIE)
									
									If cLjEspecie == "CF" .Or. cLjEspecie == "ECF"
										If Len(aNfItem) > 0
											If aNfItem[nZ][IT_LIVRO][LF_TIPO] <> "S"
												SFT->FT_TIPO := "L"
											Else
												SFT->FT_OBSERV := "NOTA FISCAL DE SERVICO"
											EndIf
										EndIf
										SFT->FT_PDV	   :=(cAliasReproc)->F2_PDV
										If LjAnalisaLeg(18)[1]
											SFT->FT_ESPECIE := "ECF"
										Endif
									EndIf

									If (cLjEspecie == "SATCE" .Or. cLjEspecie == "NFCE")
										SFT->FT_PDV	   := (cAliasReproc)->F2_PDV
									EndIf
								EndIf
							EndIf   
							
							IF aPos[FP_FT_BASNDES]
								SFT->FT_BASNDES	:= aNfItem[nZ][IT_BASNDES]
							EndIf
							If aPos[FP_FT_ICMNDES]
								SFT->FT_ICMNDES	:= aNfItem[nZ][IT_ICMNDES]
							EndIf
							IF aPos[FP_FT_GRPCST]
								SFT->FT_GRPCST	:= aNfItem[nZ][IT_GRPCST]
							EndIf
							IF aPos[FP_FT_CEST]
								SFT->FT_CEST	:= aNfItem[nZ][IT_CEST]
							EndIf
							IF aPos[FP_FT_DIFAL] .And. aPos[FP_FT_PDORI] .And. aPos[FP_FT_PDDES]
								SFT->FT_DIFAL	:= aNfItem[nZ][IT_DIFAL]
								SFT->FT_PDORI	:= aNfItem[nZ][IT_PDORI]
								SFT->FT_PDDES	:= aNfItem[nZ][IT_PDDES]
							EndIf
							IF aPos[FP_FT_VFCPDIF]
								SFT->FT_VFCPDIF	:= aNfItem[nZ][IT_VFCPDIF]
							EndIf
							IF aPos[FP_FT_BASEDES]
								SFT->FT_BASEDES	:= aNfItem[nZ][IT_BASEDES]
							EndIf
							//Cliente de destino para notas de entrada de transporte
							IF aPos[FP_FT_CLIDEST] .And. aPos[FP_FT_LOJDEST]
								SFT->FT_CLIDEST	:= aNfItem[nZ][IT_LIVRO][LF_CLIDEST]
								SFT->FT_LOJDEST	:= aNfItem[nZ][IT_LIVRO][LF_LOJDEST]	
							Endif
							IF aPos[FP_FT_FTRICMS]
								SFT->FT_FTRICMS	:= aNfItem[nZ][IT_FTRICMS]
							EndIf
							IF aPos[FP_FT_VRDICMS]
								SFT->FT_VRDICMS	:= aNfItem[nZ][IT_VRDICMS]
							EndIf
							IF aPos[FP_FT_BSICMOR]
								SFT->FT_BSICMOR	:= aNfItem[nZ][IT_BICMORI]
							EndIf
							IF aPos[FP_FT_PRCMEDP]
								SFT->FT_PRCMEDP	:= aNfItem[nZ][IT_PRCMEDP]
							EndIf
							IF aPos[FP_FTIND]
                             SFT->FT_INDICE := aNfItem[nZ][IT_INDICE]
         	                EndIf

							If aPos[FP_FT_TAFKEY]
								SFT->FT_TAFKEY	:= ""
							EndIf
							IF aPos[FP_FT_VALPEDG] 
								SFT->FT_VALPEDG	:= aNfItem[nZ][IT_VALPEDG]
							EndIf

							IF aPos[FP_FT_CSOSN] 
								SFT->FT_CSOSN	:=	aNfItem[nZ][IT_CSOSN]
							EndIf
							
							IF aPos[FP_FT_BASEINP] 
								SFT->FT_BASEINP	:=	aNfItem[nZ][IT_BASEINP]
							EndIf
							
							IF aPos[FP_FT_VALINP] 
								SFT->FT_VALINP	:=	aNfItem[nZ][IT_VALINP]
							EndIf
							
							IF aPos[FP_FT_PERCINP] 
								SFT->FT_PERCINP	:=	aNfItem[nZ][IT_PERCINP]
							EndIf
							
							IF aPos[FP_FT_BASEPRO] 
								SFT->FT_BASEPRO	:=	aNfItem[nZ][IT_BASEPRO]
							EndIf
							
							IF aPos[FP_FT_ALIQPRO] 
								SFT->FT_ALIQPRO	:=	aNfItem[nZ][IT_ALIQPRO]
							EndIf
							
							IF aPos[FP_FT_VALPRO] 
								SFT->FT_VALPRO	:=	aNfItem[nZ][IT_VALPRO]
							EndIf
							
							IF aPos[FP_FT_BASFEEF] 
								SFT->FT_BASFEEF	:=	aNfItem[nZ][IT_BASFEEF]
							EndIf
							
							IF aPos[FP_FT_ALQFEEF] 
								SFT->FT_ALQFEEF	:=	aNfItem[nZ][IT_ALQFEEF]
							EndIf
							
							IF aPos[FP_FT_VALFEEF] 
								SFT->FT_VALFEEF	:=	aNfItem[nZ][IT_VALFEEF]
							EndIf

						EndIf

						If aDic[AI_CD2]
							For nA := 1 To Len(aNfItem[nZ][IT_SPED])
								If (aNfItem[nZ][IT_LIVRO][LF_IDENT]==aLivro[nX][LF_IDENT]) .And. !aNfItem[nZ][IT_DELETED]

									//EMPRESA PÚBLICA E ISENTO
									If SA1->A1_TPESSOA$"EP" .And. aNfItem[nZ][IT_SPED][nA][SP_CST] == "40" .And. aNfItem[nZ][IT_SPED][nA][SP_IMP]$"ICM"
										lIsenEP	:= .T.
									Endif
									RecLock("CD2",.T.)
									CD2->CD2_FILIAL := xFilial("CD2")
									CD2->CD2_TPMOV  := cTpOper
									SerieNfId("CD2",1,"CD2_SERIE",,,, cSerie )
									CD2->CD2_DOC    := cNumNF
									If (cTpOper == "S" .And. !aNfItem[nZ][IT_LIVRO][LF_TIPO]$"DB") .Or.;
										(cTpOper == "E" .And. aNfItem[nZ][IT_LIVRO][LF_TIPO]$"DB")
										CD2->CD2_CODCLI := cCliFor
										CD2->CD2_LOJCLI := cLoja
									Else
										CD2->CD2_CODFOR := cCliFor
										CD2->CD2_LOJFOR	:= cLoja
									EndIf
									CD2->CD2_ITEM   := aNfItem[nZ][IT_SPED][nA][SP_ITEM]
									CD2->CD2_CODPRO := aNfItem[nZ][IT_SPED][nA][SP_CODPRO]
									CD2->CD2_IMP    := aNfItem[nZ][IT_SPED][nA][SP_IMP]
									CD2->CD2_ORIGEM := aNfItem[nZ][IT_SPED][nA][SP_ORIGEM]
									CD2->CD2_CST    := aNfItem[nZ][IT_SPED][nA][SP_CST]
									CD2->CD2_MODBC  := aNfItem[nZ][IT_SPED][nA][SP_MODBC]
									CD2->CD2_MVA    := aNfItem[nZ][IT_SPED][nA][SP_MVA]
									If aNFItem[nZ][IT_TS][TS_BASEICM]==100 .And. aNfItem[nZ][IT_TS][TS_LFICM]$"IO" .And. aNfItem[nZ][IT_SPED][nA][SP_IMP]$"SOL|ICM"
										CD2->CD2_PREDBC := aNFItem[nZ][IT_TS][TS_BASEICM]
									Else
										CD2->CD2_PREDBC := aNfItem[nZ][IT_SPED][nA][SP_PREDBC] 
									Endif
									CD2->CD2_BC     := IIf(!lIsenEP,aNfItem[nZ][IT_SPED][nA][SP_BC],0)
									CD2->CD2_ALIQ   := IIf(!lIsenEP,aNfItem[nZ][IT_SPED][nA][SP_ALIQ],0)
									CD2->CD2_VLTRIB := IIf(!lIsenEP,aNfItem[nZ][IT_SPED][nA][SP_VLTRIB],0)
									IF (aNfItem[nZ][IT_SPED][nA][SP_IMP]$ "PS2|CF2")
										CD2->CD2_QTRIB  := IIF(aSX6[MV_PISPAUT] .AND. aSX6[MV_PISCOFP],aNfItem[nZ][IT_SPED][nA][SP_BC],aNfItem[nZ][IT_SPED][nA][SP_QTRIB])
									ELSE
										CD2->CD2_QTRIB  := aNfItem[nZ][IT_SPED][nA][SP_QTRIB]
									ENDIF
									// Tratamento de Pauta de Pis e Cofins
									IF (aNfItem[nZ][IT_SPED][nA][SP_IMP]$ "PS2|CF2")
										If	(aNfItem[nZ][IT_SPED][nA][SP_IMP]$ "PS2") // PIS
											If (aNfItem[nZ][IT_VALPS2] > 0 .Or. aNfItem[nZ][IT_BASEPS2] > 0) .AND.(Empty(aNFitem[nZ,IT_EXCECAO]) .Or. Empty(aNFItem[nZ,IT_EXCECAO,10]) .Or. aNfItem[nZ,IT_QUANT]==0)
												CD2->CD2_PAUTA  := aNfItem[nZ][IT_PRD][SB_VLR_PIS]
											ELSE
												CD2->CD2_PAUTA  := aNFItem[nZ,IT_EXCECAO,10]
											ENDIF
										ELSE	//Cofins
											IF (aNfItem[nZ][IT_VALCF2] > 0 .Or. aNfItem[nZ][IT_BASECF2] > 0) .AND. (Empty(aNFitem[nZ,IT_EXCECAO]).Or.Empty(aNFItem[nZ,IT_EXCECAO,11]).Or.aNfItem[nZ,IT_QUANT]==0)
												CD2->CD2_PAUTA  := aNfItem[nZ][IT_PRD][SB_VLR_COF]
											ELSE
												CD2->CD2_PAUTA  := aNFItem[nZ,IT_EXCECAO,11]
											ENDIF
										ENDIF
									ELSE
										CD2->CD2_PAUTA  := aNfItem[nZ][IT_SPED]	[nA][SP_PAUTA]
									ENDIF
									CD2->CD2_COD_MN := aNfItem[nZ][IT_SPED][nA][SP_COD_MN]

									If aPos[FP_CD2_PARTIC]
										CD2->CD2_PARTIC  := aNfItem[nZ][IT_SPED][nA][SP_PARTICM]
									EndIf
									If aPos[FP_CD2_FORMU]
										CD2->CD2_FORMU  := cFormul
									EndIf
									If aPos[FP_CD2_DESCZF]
										CD2->CD2_DESCZF  := aNfItem[nZ][IT_SPED][nA][SP_DESCZF]
									EndIf
									If aPos[FP_CD2_GRPCST]
										CD2->CD2_GRPCST  := aNfItem[nZ][IT_SPED][nA][SP_GRPCST]
									EndIf
									If aPos[FP_CD2_CEST]
										CD2->CD2_CEST  := aNfItem[nZ][IT_SPED][nA][SP_CEST]
									EndIf
									If aPos[FP_CD2_PICMDF]
										CD2->CD2_PICMDF := aNfItem[nZ][IT_SPED][nA][SP_PICMDIF]
									EndIf
									If aPos[FP_CD2_PDDES] .And. aPos[FP_CD2_PDORI] .And. aPos[FP_CD2_VDDES] .And. aPos[FP_CD2_ADIF] .And. aPos[FP_CD2_PFCP] .And. aPos[FP_CD2_VFCP]
										CD2->CD2_VDDES := aNfItem[nZ][IT_SPED][nA][SP_VDDES]
										CD2->CD2_PDDES := aNfItem[nZ][IT_SPED][nA][SP_PDDES]
										CD2->CD2_PDORI := aNfItem[nZ][IT_SPED][nA][SP_PDORI]
										CD2->CD2_ADIF := aNfItem[nZ][IT_SPED][nA][SP_ADIF]
										CD2->CD2_PFCP := aNfItem[nZ][IT_SPED][nA][SP_PFCP]
										CD2->CD2_VFCP := aNfItem[nZ][IT_SPED][nA][SP_VFCP]
									Endif
									If aPos[FP_CD2_DESONE]
										CD2->CD2_DESONE := aNfItem[nZ][IT_SPED][nA][SP_DESONE]
									EndIf
									If aPos[FP_CD2_PDEVOL]
										CD2->CD2_PDEVOL := aNfItem[nZ][IT_SPED][nA][SP_PDEVOL]
									EndIf
									lIsenEP	:= .F.
									MsUnLock()
								Endif
							Next nA
						EndIf
						If (aNfItem[nZ][IT_LIVRO][LF_IDENT]==aLivro[nX][LF_IDENT]) .And. !aNfItem[nZ][IT_DELETED]
							// Ponto de entrada para atualizar o Relac.Imp.Doc.Fiscal e/ou Livro Fiscal por Item
							If aPE[PE_XFCD2SFT]
								ExecBlock("XFCD2SFT",.F.,.F.)
							EndIf
						EndIf
					Next nZ
				EndIf
			EndIf
		Next nX
	EndIf

	// Deleta os registros fiscais cancelados.
	If Len(aRecSF3) > Len(aLivro)
		For nX := (Len(aLivro)+1) To Len(aRecSF3)
			//Exclui as tabelas de complementos por NF do Sped
			If lSped
				M926DlSped(1,SF3->F3_NFISCAL,SF3->F3_SERIE,SF3->F3_CLIEFOR,SF3->F3_LOJA,SF3->F3_CFO)
			Endif
			SF3->(MsGoto(aRecSF3[nX]))
			RecLock("SF3",.F.)
			SF3->(dbDelete())
		Next nX
	EndIf

	If (cPaisLoc=="BRA" .And. aDic[AI_SFT] )
		If Len(aRecSFT) > Len(aNfItem)
			For nX := (Len(aNfItem)+1) To Len(aRecSFT)
				//Exclui as tabelas de complementos por item do Sped
				If lSped
					M926DlSped(2,SFT->FT_NFISCAL,SFT->FT_SERIE,SFT->FT_CLIEFOR,SFT->FT_LOJA,SFT->FT_TIPOMOV,SFT->FT_ITEM,SFT->FT_PRODUTO)
				Endif
				SFT->(MsGoto(aRecSFT[nX]))
				RecLock("SFT",.F.)

				If aPos[FP_FT_TAFKEY]
					SFT->FT_TAFKEY	:= ""
				EndIf

				SFT->(dbDelete())
			Next nX
		EndIf
	EndIf
Case nCD2 == 1
	If (cPaisLoc=="BRA" .And. aDic[AI_CD2])
		dbSelectArea("CD2")
		dbSetOrder(2)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				cAliasCD2 := "MaFisAtuCD2"
				lQuery    := .T.
				cQuery := "SELECT CD2_FILIAL,CD2_TPMOV,CD2_DOC,CD2_SERIE,CD2_CODCLI,CD2_LOJCLI,CD2_CODFOR,CD2_LOJFOR,R_E_C_N_O_ CD2RECNO "
				cQuery += "FROM "+RetSqlName("CD2")+" CD2 "
				cQuery += "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
				cQuery += "CD2.CD2_SERIE='"+cSerie+"' AND "
				cQuery += "CD2.CD2_DOC='"+cNumNF+"' AND "
				cQuery += "CD2.CD2_TPMOV='"+cTpOper+"' AND "
				If (cTpOper=="E" .And. !aNfCab[NF_TIPONF]$"DB")
					If !cFormul=="S"
					cQuery += "CD2.CD2_CODFOR='"+cCliFor+"' AND "
					cQuery += "CD2.CD2_LOJFOR='"+cLoja+"' AND "
					EndIf
				EndIf
				If aPos[FP_CD2_FORMU] .And. cFormul=="S"
					cQuery += "CD2.CD2_FORMU='S' AND "
				EndIf
				cQuery += "CD2.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(CD2->(IndexKey()))
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCD2)
			Else
		#ENDIF
				MsSeek(xFilial("CD2")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".Or.cFormul=="S"),cCliFor+cLoja,""))
		#IFDEF TOP
			EndIf
		#ENDIF
		While (!Eof() .And.;
			(cAliasCD2)->CD2_FILIAL == xFilial("CD2") .And.;
			(cAliasCD2)->CD2_TPMOV  == cTpOper	.And.;
			(cAliasCD2)->CD2_DOC    == cNumNF  .And.;
			(cAliasCD2)->CD2_SERIE  == cSerie  .And.;
			IIf(cTpOper=="S" .Or. (cTpOper=="E" .And. aNfCab[NF_TIPONF]$"DB") .Or. cFormul=="S",.T.,(cAliasCD2)->CD2_CODFOR == cCliFor .And. (cAliasCD2)->CD2_LOJFOR == cLoja))

			If lQuery
				CD2->(dbGoto((cAliasCD2)->CD2RECNO))
			EndIf

			RecLock("CD2")
			dbdelete()
			MsUnLock()

			dbSelectArea(cAliasCD2)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasCD2)
			dbCloseArea()
			dbSelectArea("CD2")
		EndIf
	EndIf
	For nZ := 1 To Len(aNfItem)
		If aNFCab[NF_OPERNF] == "S"
			dbSelectArea("SD2")
			dbSetOrder(3)
			MsSeek(xFilial("SD2")+cNumNF+cSerie+cCliFor+cLoja+aNfItem[nZ][IT_PRODUTO]+aNfItem[nZ][IT_ITEM])
			cCtaCont := SD2->D2_CONTA
		Else
			dbSelectArea("SD1")
			dbSetOrder(1)
			MsSeek(xFilial("SD1")+cNumNF+cSerie+cCliFor+cLoja+aNfItem[nZ][IT_PRODUTO]+aNfItem[nZ][IT_ITEM])
			cCtaCont := SD1->D1_CONTA
		EndIf
		If aDic[AI_CD2]
			For nA := 1 To Len(aNfItem[nZ][IT_SPED])
				If !aNfItem[nZ][IT_DELETED]
					RecLock("CD2",.T.)
					CD2->CD2_FILIAL := xFilial("CD2")
					CD2->CD2_TPMOV  := cTpOper
					SerieNfId("CD2",1,"CD2_SERIE",,,, cSerie )
					CD2->CD2_DOC    := cNumNF
					If (cTpOper == "S" .And. !aNfItem[nZ][IT_LIVRO][LF_TIPO]$"DB") .Or.;
						(cTpOper == "E" .And. aNfItem[nZ][IT_LIVRO][LF_TIPO]$"DB")
						CD2->CD2_CODCLI := cCliFor
						CD2->CD2_LOJCLI := cLoja
					Else
						CD2->CD2_CODFOR := cCliFor
						CD2->CD2_LOJFOR	:= cLoja
					EndIf
					CD2->CD2_ITEM   := aNfItem[nZ][IT_SPED][nA][SP_ITEM]
					CD2->CD2_CODPRO := aNfItem[nZ][IT_SPED][nA][SP_CODPRO]
					CD2->CD2_IMP    := aNfItem[nZ][IT_SPED][nA][SP_IMP]
					CD2->CD2_ORIGEM := aNfItem[nZ][IT_SPED][nA][SP_ORIGEM]
					CD2->CD2_CST    := aNfItem[nZ][IT_SPED][nA][SP_CST]
					CD2->CD2_MODBC  := aNfItem[nZ][IT_SPED][nA][SP_MODBC]
					CD2->CD2_MVA    := aNfItem[nZ][IT_SPED][nA][SP_MVA]
					If aNFItem[nZ][IT_TS][TS_BASEICM]== 100 .And. aNfItem[nZ][IT_LIVRO][LF_TIPO]$"IO" .And. aNfItem[nZ][IT_SPED][nA][SP_IMP]$"SOL|ICM"
						CD2->CD2_PREDBC := aNFItem[nZ][IT_TS][TS_BASEICM]
					Else
						CD2->CD2_PREDBC := aNfItem[nZ][IT_SPED][nA][SP_PREDBC] 
					Endif
					CD2->CD2_BC     := aNfItem[nZ][IT_SPED][nA][SP_BC]
					CD2->CD2_ALIQ   := aNfItem[nZ][IT_SPED][nA][SP_ALIQ]
					CD2->CD2_VLTRIB := aNfItem[nZ][IT_SPED][nA][SP_VLTRIB]
					CD2->CD2_QTRIB  := aNfItem[nZ][IT_SPED][nA][SP_QTRIB]
					CD2->CD2_PAUTA  := aNfItem[nZ][IT_SPED][nA][SP_PAUTA]
					CD2->CD2_COD_MN := aNfItem[nZ][IT_SPED][nA][SP_COD_MN]
					If aPos[FP_CD2_FORMU]
						CD2->CD2_FORMU  := cFormul
					EndIf
					If aPos[FP_CD2_DESCZF]
						CD2->CD2_DESCZF := aNfItem[nZ][IT_SPED][nA][SP_DESCZF]
					EndIf
					If aPos[FP_CD2_GRPCST]
						CD2->CD2_GRPCST  := aNfItem[nZ][IT_SPED][nA][SP_GRPCST]
					EndIf
					MsUnLock()
				Endif
			Next nA
		EndIf
	Next nZ
	// Ponto de entrada para atualizar o Relac.Imp.Doc.Fiscal e/ou Livro Fiscal por Item
	If aPE[PE_XFCD2SFT]
		ExecBlock("XFCD2SFT",.F.,.F.)
	EndIf

OtherWise
	If (cPaisLoc=="BRA" .And. aDic[AI_CD2])
		dbSelectArea("CD2")
		dbSetOrder(2)
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				cAliasCD2 := "MaFisAtuCD2"
				lQuery    := .T.
				cQuery := "SELECT CD2_FILIAL,CD2_TPMOV,CD2_DOC,CD2_SERIE,CD2_CODCLI,CD2_LOJCLI,CD2_CODFOR,CD2_LOJFOR,R_E_C_N_O_ CD2RECNO "
				cQuery += "FROM "+RetSqlName("CD2")+" CD2 "
				cQuery += "WHERE CD2.CD2_FILIAL='"+xFilial("CD2")+"' AND "
				cQuery += "CD2.CD2_SERIE='"+cSerie+"' AND "
				cQuery += "CD2.CD2_DOC='"+cNumNF+"' AND "
				cQuery += "CD2.CD2_TPMOV='"+cTpOper+"' AND "
				If (cTpOper=="E" .And. !aNfCab[NF_TIPONF]$"DB")
					If !cFormul=="S"
					cQuery += "CD2.CD2_CODFOR='"+cCliFor+"' AND "
					cQuery += "CD2.CD2_LOJFOR='"+cLoja+"' AND "
					EndIf
				EndIf
				If aPos[FP_CD2_FORMU] .And. cFormul=="S"
					cQuery += "CD2.CD2_FORMU='S' AND "
				EndIf
				cQuery += "CD2.D_E_L_E_T_=' ' "
				cQuery += "ORDER BY "+SqlOrder(CD2->(IndexKey()))
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCD2)
			Else
		#ENDIF
				MsSeek(xFilial("CD2")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".Or.cFormul=="S"),cCliFor+cLoja,""))
		#IFDEF TOP
			EndIf
		#ENDIF
		While (!Eof() .And.;
			(cAliasCD2)->CD2_FILIAL == xFilial("CD2") .And.;
			(cAliasCD2)->CD2_TPMOV  == cTpOper	.And.;
			(cAliasCD2)->CD2_DOC    == cNumNF  .And.;
			(cAliasCD2)->CD2_SERIE  == cSerie  .And.;
			IIf(cTpOper=="S" .Or. (cTpOper=="E" .And. aNfCab[NF_TIPONF]$"DB") .Or. cFormul=="S",.T.,(cAliasCD2)->CD2_CODFOR == cCliFor .And. (cAliasCD2)->CD2_LOJFOR == cLoja))

			If lQuery
				CD2->(dbGoto((cAliasCD2)->CD2RECNO))
			EndIf

			RecLock("CD2")
			dbdelete()
			MsUnLock()

			dbSelectArea(cAliasCD2)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasCD2)
			dbCloseArea()
			dbSelectArea("CD2")
		EndIf
	EndIf

	// Carega o Array contendo os Registros Fiscais (SF3)
	dbSelectArea("SF3")
	dbSetOrder(If(cTpOper == "S".Or.cFormul=="S",5,4))
	#IFDEF TOP
		If TcSrvType()<>"AS/400"
			cAliasSF3 := "MaFisAtuSF3"
			lQuery    := .T.
			cQuery := "SELECT F3_FILIAL,F3_NFISCAL,F3_SERIE,F3_CLIEFOR,"
			cQuery += "F3_LOJA,F3_CFO,F3_FORMUL,R_E_C_N_O_ SF3RECNO "
			cQuery += "FROM "+RetSqlName("SF3")+" SF3 "
			cQuery += "WHERE SF3.F3_FILIAL='"+xFilial("SF3")+"' AND "
			cQuery += "SF3.F3_SERIE='"+cSerie+"' AND "
			cQuery += "SF3.F3_NFISCAL='"+cNumNF+"' AND "
         If cPaisLoc<>"BRA" .or. !(cTpOper=="S".Or.cFormul=="S")
				cQuery += "SF3.F3_CLIEFOR='"+cCliFor+"' AND "
				cQuery += "SF3.F3_LOJA='"+cLoja+"' AND "
			EndIf
			cQuery += "SF3.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SF3->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF3,.T.,.T.)
		Else
	#ENDIF
		MsSeek(xFilial("SF3")+IIf(cTpOper=="S".Or.cFormul=="S",cSerie+cNumNF,cCliFor+cLoja+cNumNF+cSerie))
		#IFDEF TOP
		EndIf
		#ENDIF
	While (!Eof().And. (cAliasSF3)->F3_FILIAL == xFilial("SF3") .And.;
			(cAliasSF3)->F3_NFISCAL == cNumNF .And.;
			(cAliasSF3)->F3_SERIE == cSerie .And.;
			IIf(cTpOper=="S".Or.cFormul=="S",.T.,(cAliasSF3)->F3_CLIEFOR == cCliFor .And.;
			(cAliasSF3)->F3_LOJA == cLoja) )
		If ((cTpOper == "E" .And. Substr((cAliasSF3)->F3_CFO,1,1) < "5" .And. (cAliasSF3)->F3_FORMUL == cFormul) .Or.;
				(cTpOper == "S" .And. Substr((cAliasSF3)->F3_CFO,1,1) > "4")) .Or. ( (SubStr((cAliasSF3)->F3_CFO,1,3)$"999#000") )
			If lQuery
				aadd(aRecSF3,(cAliasSF3)->SF3RECNO)
			Else
				aadd(aRecSF3,RecNo())
			EndIf
		EndIf
		dbSelectArea(cAliasSF3)
		dbSkip()
	EndDo
	If lQuery
		dbSelectArea(cAliasSF3)
		dbCloseArea()
		dbSelectArea("SF3")
	EndIf
	If (cPaisLoc=="BRA" .And. aDic[AI_SFT] )
		dbSelectArea("SFT")
		dbSetOrder(1)
		#IFDEF TOP
			cAliasSFT := "MaFisAtuSFT"
			lQuery    := .T.
			cQuery := "SELECT FT_FILIAL, FT_TIPOMOV, FT_NFISCAL,FT_SERIE,FT_CLIEFOR,FT_LOJA,"
			cQuery += "FT_CFOP,FT_FORMUL,FT_DTCANC, R_E_C_N_O_ SFTRECNO "
			cQuery += "FROM "+RetSqlName("SFT")+" SFT "
			cQuery += "WHERE SFT.FT_FILIAL='"+xFilial("SFT")+"' AND "
			cQuery += "SFT.FT_TIPOMOV='"+cTpOper+"' AND "
			cQuery += "SFT.FT_SERIE='"+cSerie+"' AND "
			cQuery += "SFT.FT_NFISCAL='"+cNumNF+"' AND "
			If !(cTpOper=="S".Or.cFormul=="S")
				cQuery += "SFT.FT_CLIEFOR='"+cCliFor+"' AND "
				cQuery += "SFT.FT_LOJA='"+cLoja+"' AND "
			EndIf
			cQuery += "SFT.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SFT->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFT)
			TcSetField(cAliasSFT,"FT_DTCANC","D",8,0)
		#ELSE
			MsSeek(xFilial("SFT")+cTpOper+cSerie+cNumNF+IIf(!(cTpOper=="S".Or.cFormul=="S"),cCliFor+cLoja,""))
		#ENDIF
		While (!Eof().And. (cAliasSFT)->FT_FILIAL == xFilial("SFT") .And.;
			(cAliasSFT)->FT_NFISCAL == cNumNF .And. (cAliasSFT)->FT_SERIE == cSerie .And.;
			IIf(cTpOper=="S".Or.cFormul=="S",.T.,(cAliasSFT)->FT_CLIEFOR == cCliFor .And. (cAliasSFT)->FT_LOJA == cLoja) )
			If ((cTpOper == "E" .And. Substr((cAliasSFT)->FT_CFOP,1,1) < "5" .And. (cAliasSFT)->FT_FORMUL == cFormul) .Or.;
					(cTpOper == "S" .And. Substr((cAliasSFT)->FT_CFOP,1,1) > "4")) .Or. ( (SubStr((cAliasSFT)->FT_CFOP,1,3)$"999#000") )
				If lQuery
					aadd(aRecSFT,(cAliasSFT)->SFTRECNO)
				Else
					aadd(aRecSFT,RecNo())
				EndIf
			EndIf
			dbSelectArea(cAliasSFT)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSFT)
			dbCloseArea()
			dbSelectArea("SFT")
		EndIf
	EndIf
	// Cancelamento dos Livros Fiscais.
	dbSelectArea('SF3')
	For nX := 1 to Len(aRecSF3)
		If cFormul == "S" .Or. cTpOper == "S"
			MsGoto(aRecSF3[nX])
			RecLock("SF3",.F.)
			If IIf(cPaisLoc<>"BRA",lAnulaSF3,.T.)
				SF3->F3_DTCANC := dDataBase
				If nModulo = 43
					SF3->F3_OBSERV := STR0046	//"CTE CANCELADO"
				Else
					If aPos[FP_F3_SERSAT] .And. !Empty(SF3->F3_SERSAT)
						SF3->F3_OBSERV := "CF-e-SAT Cancelado " + cNfisCanc //Alteração Bruno Seiji //"Adicionado o numero do documento de cancelamento do SAT junto ao campo OBSERV para que seja exibido no livro fiscal"
						If aPos[FP_F3_NFISCAN]
							SF3->F3_NFISCAN := cNfisCanc
						EndIf
					Else
						SF3->F3_OBSERV := Iif("DENEGADA"$SF3->F3_OBSERV,STR0008+"/"+SF3->F3_OBSERV,STR0008) //"NF CANCELADA" OU "NF CANCELADA/NF DENEGADA"
					EndIf
				EndIf
				If cPaisLoc == "DOM"
					If aPos[FP_F3_TIPANUL] .And. FindFunction("LcGetTAnu") // Tipo Anulacao Republica Dominicana
						SF3->F3_TIPANUL := LcGetTAnu() //Funcao Localizada em LocXNF
					EndIf
					If aPos[FP_F3_NCF]
						SF3->F3_NCF := &((cAlias)->(PrefixoCpo(cAlias)+"_NCF"))
					EndIf
				EndIf

				If cPaisLoc == "ARG" .And. lProcArg
					// Rotina para marcar todas as notas fiscais que o campo F3_NFISCAL = F3_NFAGREG
					cClieForn := SF3->F3_CLIEFOR
					cLojac    := SF3->F3_LOJA
					cSeriec   := SF3->F3_SERIE
					cNfAgreg  := SF3->F3_NFISCAL
					//
					While !EOF() .And. SF3->F3_FILIAL==xFilial("SF3") .And.;
						SF3->F3_CLIEFOR==cClieForn	.And. SF3->F3_LOJA==cLojac	.And.;
						SF3->F3_NFAGREG==cNfAgreg .And. SF3->F3_SERIE == cSeriec
						//
						RecLock("SF3",.F.)
						If  SF3->F3_NFAGREG==SF3->F3_NFISCAL
							SF3->F3_OBSERV := Iif("DENEGADA"$SF3->F3_OBSERV,STR0008+"/"+SF3->F3_OBSERV,STR0008) //"NF CANCELADA" OU "NF CANCELADA/NF DENEGADA"
						Endif
						SF3->F3_DTCANC := dDataBase
						DbSkip()
						Loop
					EndDo
				Endif
			Else
				//Exclui as tabelas de complementos por NF do Sped
				If lSped
					M926DlSped(1,SF3->F3_NFISCAL,SF3->F3_SERIE,SF3->F3_CLIEFOR,SF3->F3_LOJA,SF3->F3_CFO)
				Endif

				If cPaisLoc == "ARG" .And. lProcArg
					// Rotina para deletar todas as notas fiscais que o campo F3_NFISCAL = F3_NFAGREG
					cClieForn := SF3->F3_CLIEFOR
					cLojac    := SF3->F3_LOJA
					cSeriec   := SF3->F3_SERIE
					cNfAgreg  := SF3->F3_NFISCAL
					//
					While !Eof() .And. SF3->F3_FILIAL==xFilial("SF3") .And.;
						SF3->F3_CLIEFOR==cClieForn	.And. SF3->F3_LOJA==cLojac	.And.;
						SF3->F3_NFAGREG==cNfAgreg .And. SF3->F3_SERIE == cSeriec
						//
						RecLock("SF3",.F.)
						DbDelete()
						MsUnLock()
						DbSkip()
						Loop
					EndDo
				Else
					dbDelete()
				Endif
			EndIf
			MsUnlock()
			If cTpOper == "S"
				// Pto de Entrada utilizado na Argentina
				If aPE[PE_M520SF3]
					ExecBlock("M520SF3",.F.,.F.)
				Endif
			EndIf
		Else
			MsGoto(aRecSF3[nX])
			//Exclui as tabelas de complementos por NF do Sped
			If lSped
				M926DlSped(1,SF3->F3_NFISCAL,SF3->F3_SERIE,SF3->F3_CLIEFOR,SF3->F3_LOJA,SF3->F3_CFO)
			Endif
			RecLock("SF3",.F.,.T.)
			dbDelete()
		EndIf
	Next nX
	If (cPaisLoc=="BRA" .And. aDic[AI_SFT])
		dbSelectArea("SFT")
		For nX := 1 to Len(aRecSFT)
			If cFormul == "S" .Or. cTpOper == "S"
				MsGoto(aRecSFT[nX])
				RecLock("SFT",.F.)

				If aPos[FP_FT_TAFKEY]
					SFT->FT_TAFKEY	:= ""
				EndIf

				If IIf(cPaisLoc<>"BRA",lAnulaSF3,.T.)
					SFT->FT_DTCANC := dDataBase
					If aPos[FP_FT_SERSAT] .And. !Empty(SFT->FT_SERSAT)
						SFT->FT_OBSERV := "CF-e-SAT Cancelado " + cNfisCanc //Alteração Bruno Seiji //"Adicionado o numero do documento de cancelamento do SAT junto ao campo OBSERV para que seja exibido no livro fiscal"
						If aPos[FP_FT_NFISCAN]
							SFT->FT_NFISCAN := cNfisCanc
						EndIf
					Else
						SFT->FT_OBSERV := Iif("DENEGADA"$SFT->FT_OBSERV,STR0008+"/"+SFT->FT_OBSERV,STR0008) //"NF CANCELADA" OU "NF CANCELADA/NF DENEGADA"
					EndIf
				Else
					If lSped
						M926DlSped(2,SFT->FT_NFISCAL,SFT->FT_SERIE,SFT->FT_CLIEFOR,SFT->FT_LOJA,SFT->FT_TIPOMOV,SFT->FT_ITEM,SFT->FT_PRODUTO)
					Endif
					dbDelete()
				EndIf
				MsUnlock()
				If cTpOper == "S"
					// Pto de Entrada utilizado na Argentina
					If aPE[PE_M520SFT]
						ExecBlock("M520SFT",.F.,.F.)
					Endif
				EndIf
			Else
				MsGoto(aRecSFT[nX])
				//Exclui as tabelas de complementos por item do Sped
				If lSped
					M926DlSped(2,SFT->FT_NFISCAL,SFT->FT_SERIE,SFT->FT_CLIEFOR,SFT->FT_LOJA,SFT->FT_TIPOMOV,SFT->FT_ITEM,SFT->FT_PRODUTO)
				Endif
				RecLock("SFT",.F.)

				If aPos[FP_FT_TAFKEY]
					SFT->FT_TAFKEY	:= ""
				EndIf

				dbDelete()
			EndIf
		Next nX
	EndIf
EndCase

If cPaisLoc == "BRA" .And. aSX6[MV_INTTAF] == "S" .And. lVldIntTAF .And. aPos[FP_FT_TAFKEY] 
	// Chama Job para intregacao NATIVA do documento fiscal no TAF
	If lTAFVldAmb
		StartJob( "DocFisxTAF",GetEnvServer(),.F., cEmpAnt,cFilAnt , {SFT->FT_NFISCAL,SFT->FT_SERIE,SFT->FT_CLIEFOR,SFT->FT_LOJA,SFT->FT_TIPOMOV,SFT->FT_ENTRADA} )
    EndIf
EndIf

RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aArea)

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³xFisAFixos³ Autor ³ Juan Jose Pereira     ³ Data ³ 30/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera array aFixo com extrutura do SF3                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function xFisAFixos()

Local aFixos  := {}
Local aArea   := {}
Local aSX3    := {}

If aCposSF3 == Nil
	If cPaisLoc=="BRA" 
		AADD(aFixos,{"F3_CFO",		""})
		AADD(aFixos,{"F3_ALIQICM",	0})
		AADD(aFixos,{"F3_VALCONT",	0})
		AADD(aFixos,{"F3_BASEICM",	0})
		AADD(aFixos,{"F3_VALICM",	0})
		AADD(aFixos,{"F3_ISENICM",	0})                      
		AADD(aFixos,{"F3_OUTRICM",	0})
		AADD(aFixos,{"F3_BASEIPI",	0})
		AADD(aFixos,{"F3_VALIPI",	0})
		AADD(aFixos,{"F3_ISENIPI",	0})
		AADD(aFixos,{"F3_OUTRIPI",	0})
		AADD(aFixos,{"F3_OBSERV",	""})
		AADD(aFixos,{"F3_VALOBSE",	0})
		AADD(aFixos,{"F3_ICMSRET",	0})
		AADD(aFixos,{"F3_LANCAM",	""})
		AADD(aFixos,{"F3_TIPO",		""})
		AADD(aFixos,{"F3_ICMSCOM",	0})
		AADD(aFixos,{"F3_CODISS",	""})
		AADD(aFixos,{"F3_IPIOBS",	0})
		AADD(aFixos,{"F3_NRLIVRO",	""})
		AADD(aFixos,{"F3_ICMAUTO",	0})
		AADD(aFixos,{"F3_BASERET",	0})
		AADD(aFixos,{"F3_FORMUL",	""})
		AADD(aFixos,{"F3_FORMULA",	""})
		AADD(aFixos,{"F3_DESPESA",	0})
		AADD(aFixos,{"F3_ICMSDIF",	0})     
		AADD(aFixos,{"F3_TRFICM",	0})
		    
		If ( SF3->(FieldPos("F3_OBSICM"))>0 )
			AADD(aFixos,{"F3_OBSICM",0})
		Else
			AADD(aFixos,{"XXX",0})			
		EndIf
				
		If ( SF3->(FieldPos("F3_OBSSOL"))>0 )
			AADD(aFixos,{"F3_OBSSOL",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If ( SF3->(FieldPos("F3_SOLTRIB"))>0 )
			AADD(aFixos,{"F3_SOLTRIB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If ( SF3->(FieldPos("F3_CFOEXT"))>0 )
			AADD(aFixos,{"F3_CFOEXT",""})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		AADD(aFixos,{"F3_ISSST",""})
		
		If ( SF3->(FieldPos("F3_RECISS"))>0 )
			AADD(aFixos,{"F3_RECISS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If ( SF3->(FieldPos("F3_ISSSUB"))>0 )
			AADD(aFixos,{"F3_ISSSUB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		AADD(aFixos,{"XXX",0})//Livro de ISS no ICMS
		
		If ( SF3->(FieldPos("F3_CREDST"))>0 )
			AADD(aFixos,{"F3_CREDST",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
				    
		If ( SF3->(FieldPos("F3_CRDEST"))>0 ) // Credito Estimulo Manaus
			AADD(aFixos,{"F3_CRDEST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
				
		If ( SF3->(FieldPos("F3_CRDPRES"))>0 )	//Credito Presumido
			AADD(aFixos,{"F3_CRDPRES",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
				
		If ( SF3->(FieldPos("F3_SIMPLES"))>0 )	//Simples - SC
			AADD(aFixos,{"F3_SIMPLES",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
				
		If ( SF3->(FieldPos("F3_CRDTRAN"))>0 )
			AADD(aFixos,{"F3_CRDTRAN",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
				                  
		If ( SF3->(FieldPos("F3_CRDZFM"))>0 ) // Credito Presumido - Zona Franca de Manaus - Entradas Interestaduais
			AADD(aFixos,{"F3_CRDZFM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
				
		If ( SF3->(FieldPos("F3_CNAE"))>0 ) // Codigo da Atividade Economica da Prestacao de Servicos
			AADD(aFixos,{"F3_CNAE",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If ( SF3->(FieldPos("F3_IDENTFT"))>0 ) // Link com o SFT
			AADD(aFixos,{"F3_IDENTFT",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³COMPATIBILIZACAO DE REFERENCIAS QUE NAO SAO GRAVADAS NO SF3 MAS SIM NO SFT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//LF_CLASFIS    //Classificacao fiscal de acordo com o F4_SITTRIB + B1_ORIGEM
		AADD(aFixos,{"XXX",""})
		//LF_CTIPI      //Codigo de Situacao tributaria do IPI
		AADD(aFixos,{"XXX",""})
		//LF_ESTOQUE    //Movimentacao fisica do estoque 
		AADD(aFixos,{"XXX",""})
		//LF_DESPIPI    //IPI sobre despesas acessorias
		AADD(aFixos,{"XXX",""})
		//LF_POSIPI     //NCM Produto
		AADD(aFixos,{"XXX",""})
		//LF_OUTRRET    //ICMS Retido escriturado coluna Outros
		AADD(aFixos,{"XXX",0})
		//LF_ISENRET    //ICMS Retido escriturado coluna Isento
		AADD(aFixos,{"XXX",0})
		//LF_ITEMORI    //Item da NF Original
		AADD(aFixos,{"XXX",""})
		  
		If ( SF3->(FieldPos("F3_CFPS"))>0 ) // Codigo Fiscal de Prestacao de Servicos
			AADD(aFixos,{"F3_CFPS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		//LF_ALIQIPI Campo F3_ALIQIPI //Aliquota de IPI
		AADD(aFixos,{"XXX",0})
		
		//valor Credito Presumido Substituicao Tributaria retido pelo contratante do servico de transporte - Decreto 44.147/2005 (MG)
		If (SF3->(FieldPos("F3_CRPRST"))>0 )
			AADD(aFixos,{"F3_CRPRST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf 
		  
		//LF_TRIBRET    // ICMS Retido escriturado coluna Tributado
		AADD(aFixos,{"XXX",0})
		
		//
		//Desconto Zona Franca de Manaus
		//
		If (SF3->(FieldPos("F3_DESCZFR"))>0 )
			AADD(aFixos,{"F3_DESCZFR",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		// Pis/Cofins Subst. Tributaria
		If (SF3->(FieldPos("F3_BASEPS3"))>0 )
			AADD(aFixos,{"F3_BASEPS3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_ALIQPS3"))>0 )
			AADD(aFixos,{"F3_ALIQPS3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		                   
		If (SF3->(FieldPos("F3_VALPS3"))>0 )
			AADD(aFixos,{"F3_VALPS3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_BASECF3"))>0 )
			AADD(aFixos,{"F3_BASECF3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_ALIQCF3"))>0 )
			AADD(aFixos,{"F3_ALIQCF3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		                   
		If (SF3->(FieldPos("F3_VALCF3"))>0 )
			AADD(aFixos,{"F3_VALCF3",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor Crédito Presumido nas operações de Saída com o ICMS destacado sobre os produtos resultantes da industrialização com componentes, partes e pecas recebidos do exterior, destinados a fabricacao de produtos de informatica, eletronicos e telecomunicacoes, por estabelecimento industrial desses setores. Tratamento conforme Art. 1º do DECRETO 4.316 de 19 de Junho de 1995 (BA).
		If (SF3->(FieldPos("F3_CRPRELE"))>0 )
			AADD(aFixos,{"F3_CRPRELE",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor do abatimento na base de calculo do ISS referente ao material aplicado
		If (SF3->(FieldPos("F3_ISSMAT"))>0 )
			AADD(aFixos,{"F3_ISSMAT",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor do Fundersul - Mato Grosso do Sul
		If (SF3->(FieldPos("F3_VALFDS"))>0 )
			AADD(aFixos,{"F3_VALFDS",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor do Estorno de Credito
		If (SF3->(FieldPos("F3_ESTCRED"))>0 )
			AADD(aFixos,{"F3_ESTCRED",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor do Credito Presumido - Simples Nacional - SC
		If (SF3->(FieldPos("F3_CRPRSIM"))>0 )
			AADD(aFixos,{"F3_CRPRSIM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Base do ICMS Autonomo - embarcador
		If (SF3->(FieldPos("F3_BASETST"))>0 )
			AADD(aFixos,{"F3_BASETST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor do ICMS Autonomo - embarcador
		If (SF3->(FieldPos("F3_VALTST"))>0 )
			AADD(aFixos,{"F3_VALTST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Antecipacao de ICMS
		If (SF3->(FieldPos("F3_ANTICMS"))>0 )
			AADD(aFixos,{"F3_ANTICMS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		//Valor Antecipacao ICMS
		If (SF3->(FieldPos("F3_VALANTI"))>0 )
			AADD(aFixos,{"F3_VALANTI",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Valor do Credito Presumido -PR (RICMS Art. 4 - ANEXO III) 
		If (SF3->(FieldPos("F3_CRPREPR"))>0 )
			AADD(aFixos,{"F3_CRPREPR",0})   
		Else
			AADD(aFixos,{"XXX",0})
		EndIf 
						
		If ( SF3->(FieldPos("F3_VALFECP"))>0 )
			AADD(aFixos,{"F3_VALFECP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		                      
		If ( SF3->(FieldPos("F3_VFECPST"))>0 )
			AADD(aFixos,{"F3_VFECPST",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_CSTPIS"))>0 )
			AADD(aFixos,{"F3_CSTPIS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_CSTCOF"))>0 )
			AADD(aFixos,{"F3_CSTCOF",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		//Credito Acumulado de ICMS - Bahia
		If (SF3->(FieldPos("F3_CREDACU"))>0)
			AADD(aFixos,{"F3_CREDACU",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		                                          
		//Valor do Credito Presumido -RO (RICMS Art. 39 - ANEXO IV) 		
		If (SF3->(FieldPos("F3_CRPRERO"))>0 )
			AADD(aFixos,{"F3_CRPRERO",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
			
		If (SF3->(FieldPos("F3_LF_VALII"))>0)
			AADD(aFixos,{"F3_LF_VALII",""})
		Else
			AADD(aFixos,{"XXX",""})                   			
		EndIf
		   
		//Valor do Credito Presumido - PE - Art. 6 Decreto n28.247
		If (SF3->(FieldPos("F3_CRPREPE"))>0 )
			AADD(aFixos,{"F3_CRPREPE",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_CSTISS"))>0 )
			AADD(aFixos,{"F3_CSTISS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		//	Cred. Presumido-art.631-A do RICMS/2008
		If (SF3->(FieldPos("F3_CPRESPR"))>0 )
			AADD(aFixos,{"F3_CPRESPR",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
							
		//Valor do FETHAB - Mato Grosso
		If (SF3->(FieldPos("F3_VALFET"))>0 )
			AADD(aFixos,{"F3_VALFET",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf                     

		//Valor do FABOV - Mato Grosso
		If (SF3->(FieldPos("F3_VALFAB"))>0 )
			AADD(aFixos,{"F3_VALFAB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf           
		
		//Valor do FACS - Mato Grosso
		If (SF3->(FieldPos("F3_VALFAC"))>0 )
			AADD(aFixos,{"F3_VALFAC",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//	Cred. Presumido-Decreto 52.586 de 28.12.2007 
		If (SF3->(FieldPos("F3_CRPRESP"))>0 )
			AADD(aFixos,{"F3_CRPRESP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//FUMACOP - MA
		If (SF3->(FieldPos("F3_VALFUM"))>0 )
			AADD(aFixos,{"F3_VALFUM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		        
		//motivo do CST = 40, 41 e 50
		If (SF3->(FieldPos("F3_MOTICMS"))>0 )
			AADD(aFixos,{"F3_MOTICMS",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
			
		//Valor do Senar
		If (SF3->(FieldPos("F3_VLSENAR"))>0 )
			AADD(aFixos,{"F3_VLSENAR",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf					  
       
       //Valor de Credito Outorgado SP
		If (SF3->(FieldPos("F3_CROUTSP"))>0 )
			AADD(aFixos,{"F3_CROUTSP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
			
		If ( SF3->(FieldPos("F3_DS43080"))>0 )
			AADD(aFixos,{"F3_DS43080",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If ( SF3->(FieldPos("F3_VL43080"))>0 )
			AADD(aFixos,{"F3_VL43080",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_CPPRODE"))>0 )
			AADD(aFixos,{"F3_CPPRODE",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_TPPRODE"))>0 )
			AADD(aFixos,{"F3_TPPRODE",""})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_CODBCC"))>0 )
			AADD(aFixos,{"F3_CODBCC",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_INDNTFR"))>0 )
			AADD(aFixos,{"F3_INDNTFR",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_TNATREC"))>0 )
			AADD(aFixos,{"F3_TNATREC",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_CNATREC"))>0 )
			AADD(aFixos,{"F3_CNATREC",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_GRUPONC"))>0 )
			AADD(aFixos,{"F3_GRUPONC",""})   
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_DTFIMNT"))>0 )
			AADD(aFixos,{"F3_DTFIMNT",CTOD("  /  /  ")})
		Else
			AADD(aFixos,{"XXX",CTOD("  /  /  ")})
		EndIf
		
		If (SF3->(FieldPos("F3_VALTPDP"))>0 )
			AADD(aFixos,{"F3_VALTPDP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_VFECPRN"))>0 )
			AADD(aFixos,{"F3_VFECPRN",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_VFESTRN"))>0 )
			AADD(aFixos,{"F3_VFESTRN",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf  
		          
		If (SF3->(FieldPos("F3_CROUTGO"))>0 )
			AADD(aFixos,{"F3_CROUTGO",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_CRDPCTR"))>0 )
			AADD(aFixos,{"F3_CRDPCTR",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf 
		
		If (SF3->(FieldPos("F3_CREDPRE"))>0 )
			AADD(aFixos,{"F3_CREDPRE",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
					            
		If (SF3->(FieldPos("F3_VFECPMG"))>0 )
			AADD(aFixos,{"F3_VFECPMG",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_VFESTMG"))>0 )
			AADD(aFixos,{"F3_VFESTMG",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_VREINT"))>0 )
			AADD(aFixos,{"F3_VREINT",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_BSREIN"))>0 )
			AADD(aFixos,{"F3_BSREIN",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_MVALCOF"))>0 )
			AADD(aFixos,{"F3_MVALCOF",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_MALQCOF"))>0 )
			AADD(aFixos,{"F3_MALQCOF",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
			
		If (SF3->(FieldPos("F3_VFECPMT"))>0 )
			AADD(aFixos,{"F3_VFECPMT",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf  
				
		If (SF3->(FieldPos("F3_VFESTMT"))>0 )
			AADD(aFixos,{"F3_VFESTMT",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf  
		
		If (SF3->(FieldPos("F3_VALPMAJ"))>0 )
			AADD(aFixos,{"F3_VALPMAJ",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf 
		
		If (SF3->(FieldPos("F3_ALQPMAJ"))>0 )
			AADD(aFixos,{"F3_ALQPMAJ",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_BASECPM"))>0 )
			AADD(aFixos,{"F3_BASECPM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_ALQCPM"))>0 )
			AADD(aFixos,{"F3_ALQCPM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_VALCPM"))>0 )
			AADD(aFixos,{"F3_VALCPM",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_BASEFMP"))>0 )
			AADD(aFixos,{"F3_BASEFMP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_VALFMP"))>0 )
			AADD(aFixos,{"F3_VALFMP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
			
		If (SF3->(FieldPos("F3_ALQFMP"))>0 )
			AADD(aFixos,{"F3_ALQFMP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf	
		
		If (SF3->(FieldPos("F3_VALFMD"))>0 )
			AADD(aFixos,{"F3_VALFMD",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
								
		//ICMS ST Cobrado anteriormente
		If (SF3->(FieldPos("F3_BASNDES"))>0 )
			AADD(aFixos,{"F3_BASNDES",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf	
		
		If (SF3->(FieldPos("F3_ICMNDES"))>0 )
			AADD(aFixos,{"F3_ICMNDES",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_BASECPB"))>0 )
			AADD(aFixos,{"F3_BASECPB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_VALCPB"))>0 )
			AADD(aFixos,{"F3_VALCPB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_ALIQCPB"))>0 )
			AADD(aFixos,{"F3_ALIQCPB",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//Difal ICMS				
		If (SF3->(FieldPos("F3_DIFAL"))>0 )			
			AADD(aFixos,{"F3_DIFAL",0})
		Else
			AADD(aFixos,{"XXX",0})		
		EndIf
		
		If (SF3->(FieldPos("F3_VFCPDIF"))>0 )			
			AADD(aFixos,{"F3_VFCPDIF",0})
		Else
			AADD(aFixos,{"XXX",0})		
		EndIf
				
		If (SF3->(FieldPos("F3_BASEDES"))>0 )
			AADD(aFixos,{"F3_BASEDES",0})			
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_BSICMOR"))>0 ) 
			AADD(aFixos,{"F3_BSICMOR",0})			
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_VALFUND"))>0 ) 
			AADD(aFixos,{"F3_VALFUND",0})			
		Else
			AADD(aFixos,{"XXX",0})
		EndIf

		If (SF3->(FieldPos("F3_VALIMA"))>0 ) 
			AADD(aFixos,{"F3_VALIMA",0})			
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_VALFASE"))>0 ) 
			AADD(aFixos,{"F3_VALFASE",0})			
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³COMPATIBILIZACAO DE REFERENCIAS QUE NAO SAO GRAVADAS NO SF3 MAS SIM NO SFT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		// LF_PRCMEDP - Preço Médio Ponderado, para ser utilizado como base de ICMS ST
		AADD(aFixos,{"XXX",0})		
		// LF_VALPEDG - Valor do Pedágio, informado pela rotina MATA116.
		AADD(aFixos,{"XXX",0})
		// LF_CSOSN  - CSOSN
		AADD(aFixos,{"XXX",""})
		// LF_BASEINP - Base do INSS Patronal
		AADD(aFixos,{"XXX",0})
		// LF_PERCINP - Percentual do INSS Patronal
		AADD(aFixos,{"XXX",0})
		
		If (SF3->(FieldPos("F3_VALINP"))>0 ) 
			AADD(aFixos,{"F3_VALINP",0})			
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		If (SF3->(FieldPos("F3_TRIBMU"))>0 )
			AADD(aFixos,{"F3_TRIBMU",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_AFRMIMP"))>0 )
			AADD(aFixos,{"F3_AFRMIMP",0})
		Else
			AADD(aFixos,{"XXX",0})
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³COMPATIBILIZACAO DE REFERENCIAS QUE NAO SAO GRAVADAS NO SF3 MAS SIM NO SFT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// LF_VOPDIF - Valor do ICMS da Operação - Sem diferimento (Valor como se não tivesse o diferimento)
		AADD(aFixos,{"XXX",0})
		
		If (SF3->(FieldPos("F3_CLIDEST"))>0 )
			AADD(aFixos,{"F3_CLIDEST",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
		If (SF3->(FieldPos("F3_LOJDEST"))>0 )
			AADD(aFixos,{"F3_LOJDEST",""})
		Else
			AADD(aFixos,{"XXX",""})
		EndIf
		
	Else
		aArea := GetArea()
		dbSelectArea("SX3")
		aSX3:=GetArea()
		dbSetOrder(1)
		MsSeek("SF3")
		While !Eof() .And. SX3->X3_ARQUIVO == "SF3"
			If (X3Uso(X3_USADO) .Or. (Substr(X3_CAMPO,1,9) $ "F3_BASIMP,F3_ALQIMP,F3_VALIMP,F3_RETIMP"))
				AAdd(aFixos,{RTrim(SX3->X3_CAMPO),If(SX3->X3_TIPO="N",0,"")})
			EndIf
			dbSelectArea( "SX3" )
			dbSkip()
		EndDo
		RestArea(aSX3)
		RestArea(aArea)
	EndIf
	aCposSF3 := aClone(aFixos)
Else
	aFixos := aClone(aCposSF3)
EndIf

Return(aFixos)

/*/{Protheus.doc} xFisVldRel()
@description Funcao utilizada para validar o release do cliente.
@param
	cVersao -> Versao do sistema.
	cRelease -> Release do sistema.
	lV12Only -> Flag p/ indicar se a estrutura eh exclusiva da V12.
	cRelSX -> Release de liberacao da estrutura.
@author joao.pellegrini
@since 12/09/2016
/*/
Static Function xFisVldRel(cVersao, cRelease, lV12Only, cRelSX)

Local lRet := .T.

DEFAULT lV12Only := .F.
DEFAULT cRelSX := ""

// Se o conteudo for Empty a estrutura estará disponível para todas as 
// versoes/releases, portanto nao preciso fazer a verificacao.
If !Empty(cRelSX)
	
	If cVersao == "12"
		
		// Se for versao 12, verifico se o release liberado (cRelSX) eh igual 
		// ou superior ao release do ambiente.	
		lRet := cRelSX >= cRelease 
		
	Else
	
		// Para as demais versoes nao posso comparar com ">=" pois o release
		// do RPO sera, por exemplo, "R8" e "R8" sempre sera maior do que
		// "12.1.XXX", portanto o resultado seria sempre ".T.". 
		// Assim, verifico apenas a flag "lV12Only", que indica se a estrutura 
		// eh exclusiva da V12. Se nao for, entendo que a estrutura está
		// disponivel para as demais versoes e retorno ".T.".	
		lRet := !lV12Only
	
	EndIf

EndIf

Return lRet