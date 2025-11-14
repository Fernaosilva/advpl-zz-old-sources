#INCLUDE "FIVEWIN.CH"
#INCLUDE "GPER070.CH" 
#INCLUDE "PROTHEUS.CH"
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤Цo    ЁGP056Fer  Ё Autor Ё Emerson Campos                    Ё Data Ё 18/10/2011 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Impressao de ProgramaГЦo de Rateio Ferias                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё GP056Fer()                                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                                 Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё                ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL                     Ё╠╠
╠╠цддддддддддддбддддддддддбддддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data     Ё FNC            Ё  Motivo da Alteracao                       Ё╠╠
╠╠цддддддддддддеддддддддддеддддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁEmerson Cam.Ё28/11/2011ЁM11.6_RH/REQ001 Ё Criacao do relatorio de programacao rateio Ё╠╠
╠╠ЁMariana M.  Ё16/06/2015ЁTSKEMV          ЁAjuste no relatorio provisao mensal do 13o  Ё╠╠
╠╠Ё            Ё          Ё                Ёsalario, pois fica fora da margem			Ё╠╠
╠╠цддддддддддддеддддддддддеддддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            Ё          Ё                Ё                                            Ё╠╠
╠╠юддддддддддддаддддддддддаддддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ 
*/
Function GP056Fer()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis Locais (Basicas)							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cString :="SRA"        	    // alias do arquivo principal (Base)
Local aOrd	  := {STR0001,STR0002,STR0003,STR0004,STR0081} //"Matricula"###"C.Custo"###"Nome"###"C.Custo+Nome"###"C.Custo do Movto"
Local cDesc1  := STR0005			//"Emiss└o da Provis└o de F┌rias."
Local cDesc2  := STR0006			//"ser═ impresso de acordo com os parametros solicitados"
Local cDesc3  := STR0007			//"pelo usu═rio."
Local cTpRtProv	:= "RPF"			//RPF - Rateio Provisao FИrias

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis Private(Basicas)					         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aReturn  := {STR0008, 1,STR0009, 2, 2, 1, "",1 }		// "Zebrado"###"Administra┤└o"
Private nomeprog := "GPER070"
Private nLastKey := 0
Private cPerg	 := "GPR070"              
Private cPict1  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 999,999,999.99",TM(999999999,14,MsDecimais(1)))  // "@E 99,999,999,999.99
Private cPict2  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 999999999.99"  ,TM(999999999,12,MsDecimais(1)))  // "@E 999999999.99
Private cPict3  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 9999999999.99" ,TM(9999999999,13,MsDecimais(1)))  // "@E 9999999999.99
Private cPict4  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 99999999999.99",TM(99999999999,14,MsDecimais(1)))  // "@E 99999999999.99
Private cPict5  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 9999999.99"  ,TM(9999999,10,MsDecimais(1)))  		// "@E 9999999.99

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis Utilizadas na funcao IMPR 					     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private Titulo	 := STR0078			//"PROVIS▌O MENSAL DE FERIAS "
Private AT_PRG	 := "GPER070"
Private wCabec0  := 1
Private wCabec1  := STR0011 //"Data Base: "
Private CONTFL   :=1
Private LI		 :=0
Private nTamanho :="M"

#IFDEF TOP
	TCInternal(5,"*OFF")   // Desliga Refresh no Lock do Top
#ENDIF

      
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas					  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
pergunte("GPR070",.F.)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT				  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel:="GPER070"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega variaveis privates comuns a GPEA070,GPER070 e GPEM070|
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
GPEProvisao(wnRel,cString,Titulo,,2,,cTpRtProv)
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤Цo    ЁGP056Dec  Ё Autor Ё Emerson Campos                    Ё Data Ё 25/10/2011 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Impressao de ProgramaГЦo de Rateio Decimo Terceiro                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё GP056Dec()                                                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Generico                                                                 Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё                ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL                     Ё╠╠
╠╠цддддддддддддбддддддддддбддддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data     Ё FNC            Ё  Motivo da Alteracao                       Ё╠╠
╠╠цддддддддддддеддддддддддеддддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            Ё          Ё                Ё                                            Ё╠╠
╠╠цддддддддддддеддддддддддеддддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            Ё          Ё                Ё                                            Ё╠╠
╠╠юддддддддддддаддддддддддаддддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ 
*/
Function GP056Dec()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis Locais (Basicas)							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cString := "SRA"        			// Alias do arquivo principal (Base)
Local aOrd	  := {STR0001,STR0002,STR0003,STR0004,STR0081}   //"Matricula"###"C.Custo"###"Nome"###"C.Custo+Nome"###"C.Custo do Movto"
Local cDesc1  := STR0059				//"Emiss└o de Provis└o de 13o Salario."
Local cDesc2  := STR0006				//"Ser═ impresso de acordo com os parametros solicitados pelo"
Local cDesc3  := STR0007				//"usu═rio."
Local cTpRtProv	:= "RP13"				//RP13 - Rateio Provisao Decimo Terceiro

Private cPict1  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 999,999,999.99",TM(999999999,14,MsDecimais(1)))  // "@E 99,999,999,999.99
Private cPict2  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 999999999.99"  ,TM(999999999,12,MsDecimais(1)))  // "@E 999999999.99
Private cPict3  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 9999999999.99" ,TM(9999999999,13,MsDecimais(1)))  // "@E 9999999999.99
Private cPict4  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 99999999999.99",TM(99999999999,14,MsDecimais(1)))  // "@E 99999999999.99
Private cPict5  := If (MsDecimais(1)== 2 .OR. cPaisLoc == "BRA","@E 9999999.99"  ,TM(9999999,10,MsDecimais(1)))  		// "@E 9999999.99

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis Private(Basicas)							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aReturn  := {STR0008,1,STR0009, 2, 2, 1, "",1 }		// "Zebrado"###"Administra┤└o"
Private NomeProg := "GPER090"
Private nLastKey := 0
Private cPerg	 := "GPR090"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis Utilizadas na funcao IMPR 						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private Titulo	 := STR0079		//"PROVIS▌O MENSAL DE 13o SALARIO"
Private AT_PRG	 := "GPER090"
Private wCabec0  := 1
Private wCabec1  := STR0011	//"Data Base: "
Private CONTFL	 := 1
Private LI		 := 0
Private nTamanho := "M"

#IFDEF TOP
	TCInternal(5,"*OFF")   // Desliga Refresh no Lock do Top
#ENDIF

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajuste Perguntas									  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas							 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte("GPR090",.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

wnrel := "GPER090"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Carrega variaveis privates comuns a GPEA070,GPER070 e GPEM070|
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
GPEProvisao(wnRel,cString,Titulo,,3,,cTpRtProv)
Return