#include "rwmake.ch"
#include "protheus.ch"
#include "RHUPDAPT.CH"

// data da última atualização realizada
//#define CMP_LAST_UPDATED "31/03/2009"				// Indique aqui a data da ultima alteracao
//#define CMP_LAST_UPDATED "24/11/2011"				//01 -"Correcao do campo RE0_IDT"    
//#define CMP_LAST_UPDATED "22/07/2014"				//02 -"Ajustes nos campos RE0_FUNASS e RE0_DESLIG"
//#define CMP_LAST_UPDATED "02/01/2017"				//03 -"Ajustes nos campos da tabela REO"
#define CMP_LAST_UPDATED "10/01/2017"				//04 -"Nova consulta padrão relatórios"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RHUPDAPT  ³ Autor ³ Bruno Zavanella           ³ Data ³ 08.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina padrao do APT de Atualizacao dos SXs               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RHUPDAPT - Para execucao a partir do Remote                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaAPT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Rodrigo L.  |16/12/2010³000000285252010³Ajuste de rotinas dos módulos p/   ³±± 
±±³            ³----------³---------------³atender a Nova Interface Totvs 11  ³±±
±±³            ³----------³---------------³utilizando a função MsAdvSize(p/   ³±±
±±³            ³----------³---------------³flexibilidade da tela de acordo    ³±± 
±±³            ³----------³---------------³com a resolução). 	              ³±±   
±±³Gustavo M.  |24/11/2011³000000285252010³Correcao do campo RE0_IDT.		  ³±±
±±³Emerson Camp³30/08/2013³         THSRLP³002 - eSocial - Fase 1 - Cadastros ³±±
±±³            ³          ³0000021647/2013³de processos trabalhistas.         ³±±
±±³Emerson Camp³09/09/2013³         THSRLP³002 - eSocial - Fase 1 - Removido o³±±
±±³            ³          ³0000021647/2013³Cadastros de processos trabalhistas³±±
±±³            ³          ³               ³e transferido para o RHUPDGPE, de  ³±± 
±±³            ³          ³               ³acordo com o solicitado pelo lider.³±±  
±±³Fabio G.	   |04/08/2014³			TQBIFS³Ajuste nos campos RE0_FUNASS e 	  ³±±
±±³            ³          ³               ³ RE0_DESLIG.		   				  ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function RHUPDAPT()

cArqEmp := "SigaMat.Emp"
nModulo		:= 09
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd  	:= 	{}
PRIVATE aREOPEN	 	:= 	{} 
PRIVATE aFathers 	:=	{}
PRIVATE aMenus		:=	{}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

//--ABERTURA DO SIGAMAT
OpenSm0()
DbGoTop()

lHistorico 	:=   MsgYesNo("Deseja efetuar a atualizacao do Dicionario v." + CMP_LAST_UPDATED + "? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção") 
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 0,40 TITLE "Atualizacao do Dicionario INTEGRACAO APT X FOLHA"
	
ACTIVATE 	WINDOW oMainWnd;
			ON INIT If(lHistorico,(ProcGpe({|lEnd| Compatibiliza(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , oMainWnd:End()),oMainWnd:End()) 
																		

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³COMPATIBILIZA³ Autor ³ Bruno	               ³ Data ³07/05/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente Dicionarios de dados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador de dicionarios 				                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function COMPATIBILIZA()

Local nOpca      := 0
Local cCodEmp	 := "!!"

PRIVATE cMessage
PRIVATE aArqUpd  := {}
PRIVATE aREOPEN  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Digite uma mensagem informativa para o usuario a respeito do que sera executado a seguir. Os  ³
//³ STR0002 e STR0003 foram reservados para isso                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMens := OemToAnsi(STR0011) + Chr(13) + OemToAnsi(STR0001) + Chr(13) + OemToAnsi(STR0002) + Chr(13) + OemToAnsi(STR0003) + Chr(13) + OemToAnsi(STR0004)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso(OemToAnsi(STR0005) + CMP_LAST_UPDATED, cMens,{OemToAnsi(STR0006),OemToAnsi(STR0007)},3) == 1 //.And. OpenSX2Excl(cArqSx2,cIndSx2)
	ProcGpe({|lEnd| 	CMPProc(@lEnd)},;
						OemToAnsi(STR0008),;
						OemToAnsi(STR0009),;
						.F.)
EndIf

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LoadListApt³ Autor ³ Gustavo Maranho       ³ Data ³ 24/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega a lista de atualizacoes do SIGAAPT                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RHUPDMOD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LoadListAt()

If ( cPaisLoc == "BRA" )
	aAdd(aLista, { .F., "01", OemToAnsi(STR0048), Ctod("24/11/2011"), Ctod("//") }) //"Correcao do campo RE0_IDT"
	aAdd(aLista, { .F., "02", OemToAnsi(STR0050), Ctod("22/07/2014"), Ctod("//") }) //"Ajustes nos campos RE0_FUNASS e RE0_DESLIG"
	aAdd(aLista, { .F., "03", OemToAnsi(STR0052), Ctod("02/01/2017"), Ctod("//") }) //"Ajustes nos camposda tabela REO"
	aAdd(aLista, { .F., "04", OemToAnsi(STR0053), Ctod("10/01/2017"), Ctod("//") }) //"Nova consulta padrão relatórios"


EndIf

aSort( aLista, , , { | x, y | x[2] < y[2] } )

Return (Nil)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LoadUpdAt  ³ Autor ³ Gustavo Maranho       ³ Data ³ 24/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega as atualizacoes do SIGAAPT                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ RHUPDMOD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LoadUpdAt( cAtu )
Local aArea

DEFAULT cAtu := ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha o array aSX3Cpos com os campos a serem criados                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAtu == "01"
	If cPaisLoc == "BRA"        
		//             "ARQ","ORD" ,"CAMPO"  ,"TIPO","TAM" ,"DEC","TITULO","TITSPA","TITENG","DESCRIC",				"DESCSPA"           		,"DESCENG"              	,"PICTURE"     					,"VALID","USADO"      ,"RELACAO" ,"F3" ,NIVEL,RESERV ,CHECK  ,TRIGGER,PROPRI,	BROWSE  ,VISUAL	,CONTEXT,	OBRIGAT,	VLDUSER,CBOX,"CBOXSPA",CBOXENG,PICTVAR,WHEN,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"} 
		aAdd(aSX3Cpos,{"RE0","45","RE0_IDT" ,"N"   ,12    ,8    ,"IDT" ,"IDT"	 ,"IDT"  ,"IDT - Indice Correcao"    ,"IDT - Indice Correccion","IDT - Adjustment Index"	    , "@E 999.99999999"	   	,'' ,"€€€€€€€€€€€€€€",''       ,""  , 1     ,"„€"    ,""     ,"S"       ,""     ,"N"     ,""      ,""      ,""        ,""       ,"","","",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})
   //	CMPUpdField("SX3" ,2, "RE0_IDT"   ,"X3_TAMANHO"  ,12)
  //	CMPUpdField("SX3" ,2, "RE0_IDT"   ,"X3_DECIMAL"  ,9)
  //	CMPUpdField("SX3" ,2, "RE0_IDT"   ,"X3_PICTURE"  ,"@E 999.999999999")   
	Endif
ElseIf ( cAtu == "02" )
	If cPaisLoc == "BRA"
		//Ajustes dos campos RE0_FUNASS e RE0_DESLIG	
		//             "ARQ","ORD" ,"CAMPO"  ,"TIPO","TAM" ,"DEC"   ,"TITULO"     ,"TITSPA"       ,"TITENG"        ,"DESCRIC",			    	"DESCSPA"           		,"DESCENG"              	,"PICTURE"  ,"VALID","USADO"           ,"RELACAO"	  		  ,"F3" 	,NIVEL,RESERV ,CHECK  ,TRIGGER,PROPRI,	BROWSE  ,VISUAL	,CONTEXT,	OBRIGAT,	VLDUSER,CBOX,"CBOXSPA",CBOXENG,PICTVAR,WHEN,INIBRW ,GRPSXG	,FOLDER ,PYME   ,"CONDSQL"   ,"CHKSQL"} 
		aAdd(aSX3Cpos,{"RE0","08","RE0_FUNASS" ,"C"   ,6    ,0    ,"Func.Assoc" ,"Func.Asoc"	 ,"Ass.Employee"  ,"Funcionario Associado"    ,"Funcionario Asociado"      ,"Associated employee"	    , "@!"	   	,''     ,"€€€€€€€€€€€€€€ ",'Re0FunAssRel()'       ,"SRAREL" , 1   ,"A"   ,""     ,"S"    ,""     ,"S"     ,"A"      ,"R"      ,""        ,""       ,"","","",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})		
		aAdd(aSX3Cpos,{"RE0","09","RE0_DESLIG" ,"D"   ,8    ,0  ,"Deslig.Func." ,"Despido Func","Empl.Termin."  ,"Data Desligamento Func."   ,"Fecha Despido Func."      ,"Employee termination date" , ""    	,''     ,"€€€€€€€€€€€€€€ ",''     				   ,""      , 1   ,"A"   ,""     ,"S"    ,""     ,"S"     ,"V"       ,"R"      ,""        ,"EntGetInfo('SRA','RA_DEMISSA',RE0->RE0_RECLAM)","","","",""     ,""    ,""      ,""      ,""      ,"S"  ,""		 ,""})				
        //Criando SXB SRAREL para o campo RE0_FUNASS
		aAdd(aSXBCpos,{"SRAREL", "1", "01",  "DB",	"Relacao RDZ",			  "Relacao RDZ",			"Relacao RDZ",	"SRA" 			 })
		aAdd(aSXBCpos,{"SRAREL", "2", "01",  "01",	"Matrícula"   ,			   	"Matricula", 			"Registration",	"" 				 })
		aAdd(aSXBCpos,{"SRAREL", "2", "02",  "02",	"Nome"		  ,			   	"Nombre"   , 			"Name"        ,	"" 				 })
		aAdd(aSXBCpos,{"SRAREL", "4", "01",  "01",	"Matrícula"	  ,			   	"Matricula", 			"Registration",	"SRA->RA_MAT"    })
		aAdd(aSXBCpos,{"SRAREL", "4", "01",  "02",	"Nome"		  ,				"Nombre"   , 			"Name"        ,	"SRA->RA_NOME"   })
		aAdd(aSXBCpos,{"SRAREL", "4", "01",  "03",	"Situacao"	  ,				""		   , 			""	          ,	"SRA->RA_SITFOLH"})
		aAdd(aSXBCpos,{"SRAREL", "4", "02",  "01",	"Nome"		  ,				"Nombre"   , 			"Name"        ,	"SRA->RA_NOME"   })
		aAdd(aSXBCpos,{"SRAREL", "4", "02",  "02",	"Matrícula"	  ,			   	"Matricula", 			"Registration",	"SRA->RA_MAT"    })
		aAdd(aSXBCpos,{"SRAREL", "4", "02",  "03",	"Situacao"	  ,				""		   , 			""	          ,	"SRA->RA_SITFOLH"})
		aAdd(aSXBCpos,{"SRAREL", "5", "01",  "  ",	""            ,			   	""         , 			""            ,	"SRA->RA_MAT"    })
		aAdd(aSXBCpos,{"SRAREL", "6", "01",  "  ",	""            ,			   	""         , 			""            ,	"SRA->RA_CIC == RD0->RD0_CIC .Or. SRA->RA_MAT == M->RE0_FUNASS"})
	EndIf
ElseIf cAtu == "03"
	If cPaisLoc == "BRA"        
	   	CMPUpdField("SX3" ,2, "REO_TPDESC"   ,"X3_INIBRW"  ,'fDesc("RE5","REO "+REO->REO_TIPO,"RE5_DESCR")')  
	   	CMPUpdField("SX3" ,2, "REO_ADVNOM"   ,"X3_INIBRW"  ,'fDesc("RD0",REO->REO_CODADV,"RD0_NOME")      ') 
	   	CMPUpdField("SX3" ,2, "REO_OCORR"    ,"X3_INIBRW"  ,'MSMM(REO->REO_COCOR,80,,,,,,,,"RE6")   ')   
	Endif
ElseIf ( cAtu == "04" )
    //Criando SXB XM0APT
	aAdd(aSXBCpos,{"XM0APT", "1", "01",  "DB",	"Filiais"	  ,			    "Filiais"	,	"Filiais"	,	"SM0" 			 })
	aAdd(aSXBCpos,{"XM0APT", "2", "01",  "01",	"Código" 	  ,			   	"Codigo"	, 	"Codigo"	,	"" 				 })
	aAdd(aSXBCpos,{"XM0APT", "4", "01",  "01",	"Código"	  ,			   	"Codigo"	, 	"Codigo"	,	"M0_CODFIL"   	 })
	aAdd(aSXBCpos,{"XM0APT", "4", "01",  "02",	"Filial"	  ,				"Filial"    ,   "Filial"    ,	"M0_FILIAL"  	 })
	aAdd(aSXBCpos,{"XM0APT", "4", "01",  "03",	"Municipio"	  ,				"Municipio" ,	"Municipio"	,	"M0_CIDENT"		 })
	aAdd(aSXBCpos,{"XM0APT", "5", "01",  "  ",	""            ,			   	""          ,	""          ,	"SxbM0()"   	 })
	aAdd(aSXBCpos,{"XM0APT", "6", "01",  "  ",	""            ,			   	""          ,	""          ,	"SM0->M0_CODIGO = cEmpAnt"})

	CMPUpdField("SX1",1,"APT10R    01","X1_F3","XM0APT" )
	CMPUpdField("SX1",1,"APT20R    01","X1_F3","XM0APT" )
	CMPUpdField("SX1",1,"APT30R    01","X1_F3","XM0APT" )
	CMPUpdField("SX1",1,"APT40R    01","X1_F3","XM0APT" )
	

Endif

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPProc   ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPProc(lEnd)

Local cTexto   		:= ""
Local cFile    		:= ""
Local cMask    		:= STR0010
Local nRecno   		:= 0
Local nCont    		:=0
Local nX			:= 0
Local cCOdEmp		:= "!!" 

Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}   

Private aUpdEmp	:= {}
PRIVATE aMsgErr	 	:= {}

//--Carrega array com as Empresas do SIGAMAT
dbSelectArea("SM0")
dbGoTop()
While ! Eof()
	If cCodEmp # SM0->M0_CODIGO
		cCodEmp := SM0->M0_CODIGO
		//--Verificacao da existencia dos dicionarios para a Empresa
		If  ! RpcChkSxs( SM0->M0_CODIGO , @aMsgErr , .F. )
			If Aviso(OemToAnsi(STR0011),OemToAnsi(STR0046+cCodEmp+chr(13)+chr(10)+aMsgErr[1][2]),{OemToAnsi(STR0047),OemToAnsi(STR0007)},3) == 2 
				Return
			Else
				cTexto += Replicate("-",128) + CHR(13) + CHR(10)
				cTexto += OemToAnsi(STR0013) + SM0->M0_CODIGO + OemToAnsi(STR0014) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13) + CHR(10)
				cTexto += OemToAnsi("Não Atualizado") + CHR(13) + CHR(10)
				SM0->(dbSkip())
				Loop
			Endif	  
			aMsgErr	 := {}
			aAdd(aUpdEmp,{SM0->M0_CODIGO,FWGETCODFILIAL})
			
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			RpcClearEnv()
			OpenSm0Excl()
		Endif	
		//--Verifica a Abertura dos dicionarios exclusivo		
	
		
		aAdd(aUpdEmp,{SM0->M0_CODIGO,FWGETCODFILIAL,SM0->(Recno())})
		
	Endif	
	SM0->(dbSkip())
Enddo	

GPProcRegua(SM0->(RecCount())*8)

FOR nX := 1 TO Len(aUpdEmp)
           
	dbSelectArea("SM0")
	dbGoTo(aUpdEmp[nx,3])
	
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
	cTexto += Replicate("-",128) + CHR(13) + CHR(10)
	cTexto += OemToAnsi(STR0013) + SM0->M0_CODIGO + OemToAnsi(STR0014) + FWGETCODFILIAL + "-" + SM0->M0_NOME + CHR(13) + CHR(10)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza as perguntes de relatorios	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0015))
	cTexto += CMPAtuSX1()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o dicionario de arquivos  	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0016))
	cTexto += CMPAtuSX2()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o dicionario de dados     	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0017))
	cTexto += CMPAtuSX3()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza tabelas padrao            	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0018))
	CMPAtuSX5()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os parametros             	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0019))
	cTexto += CMPAtuSX6()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os gatilhos            	                                                       	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0020))
	CMPAtuSX7()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os folders de cadastro      	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0021))
	CMPAtuSXA()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza as consultas padrao         	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0022))
	CMPAtuSXB()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os relacionamentos        	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0045))
	CMPAtuSX9()

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os indices                 	                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GPIncProc(OemToAnsi(STR0023)) 
	cTexto += CMPAtuSIX()

	__SetX31Mode(.F.)
	For nCont := 1 To Len(aArqUpd)
		GPIncProc(OemToAnsi(STR0024)+"["+aArqUpd[nCont]+"]")
		If Select(aArqUpd[nCont])>0
			dbSelecTArea(aArqUpd[nCont])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nCont])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(OemToAnsi(STR0011),OemToAnsi(STR0025)+ aArqUpd[nCont] + OemToAnsi(STR0026),{OemToAnsi(STR0027)},2)
			cTexto += OemToAnsi(STR0025)+aArqUpd[nCont] +CHR(13)+CHR(10)
		EndIf
	Next nCont		

	RpcClearEnv()
	OpenSm0Excl()
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para atualizar dados na base de dados do cliente.                     ³
//³ Troque o nome da funcao UPDXXX pela sua funcao de atualizacao de dados.                       ³
//³ No CMP.CH digite um texto explicativo no STR0028 para o usuario                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*cAlias := "SR2"												// Digite aqui o alias do arquivo a ser tratado
aAlias	:= {"SR2"}

FOR nX := 1 TO Len(aUpdEmp)
           
	dbSelectArea("SM0")
	dbGoTo(aUpdEmp[nx,3])

	RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL,,,,, {cAlias})
	
	Processa({|| CMPZap(aAlias)},OemToAnsi(STR0028))

	RpcClearEnv()
	OpenSm0Excl()

Next nX
  */
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza Menus      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTexto += ProcMenu()


cTexto := OemToAnsi(STR0029)+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto) 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5] := (aAdvSize[5]/100) * 70.5
aAdvSize[6] :=  (aAdvSize[6]/100) * 121
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }					 
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12  
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0030) From aAdvSize[7],0 To aAdvSize[6],aAdvSize[5] PIXEL

@aObjSize[1,1]*0.3,aObjSize[1,1]*0.3 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 

oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTER

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSIX ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSIX()

Local aIndices  := {}
Local cTexto 	:= ''
Local lSIX   	:= .F.
Local lNew   	:= .F.
Local aSIX   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local cAlias 	:= ''

//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSIX com os indices a serem criados. Utilize a mesma ordem indicada na      ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	aEstrut	 := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}
	//aAdd(aSIX,{})
	
    //-- Apenas Alias cujos indices tiveram a chave modificada
    aAdd(aIndices, "SR2" )
Else
	aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME"}
//	Aadd(aSIX,{})
    aAdd(aIndices, "" )
EndIf
	
dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew.Or.UPPER(Alltrim(aSIX[i,3]))!=UPPER(AllTrim(CHAVE))
			aAdd(aArqUpd,aSIX[i,1])		
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
	
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
		
		GPIncProc(OemToAnsi(STR0031)) //
	EndIf
Next i

//-- Indices alterados deverao ser deletados ou dropados
For i:=1 to Len(aIndices)
    If !Empty( aIndices[ i ] )
	   //Elimina Arquivo de Indice que teve a chave modificada para recriá-lo ao reentrar no sistema
	   fDeleteInd( aIndices[ i ] )
	Endif
Next i	


If lSIX
	cTexto += OemToAnsi(STR0032)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fDeleteInd³ Autor ³Equipe RH              ³ Data ³ 09/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elimina Indices alterados do Alias passado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDeleteInd( cAlias )
Local cOldAlias	:= Alias()
Local lRet		:= .T.
Local cIndice	:= ''
Local cTopArq	:= ''
Local cQuery	:= ''
Local nOrdem	:= 1
Local cDriver	:= __cRDD

If ( Select(cAlias) > 0 )
	DbSelectArea(cAlias)
	DbCloseArea()
	If ( cAlias == cOldAlias )
		cOldAlias := ''
	EndIf
EndIf

DbSelectArea('SX2')
DbSetOrder(1)
If ( ! DbSeek(cAlias) )
	If ( ! Empty( cOldAlias ) )
		DbSelectArea(cOldAlias)
	EndIf
	Return(.F.)
EndIf

cIndice	 := RetArq( cDriver, AllTrim(SX2->X2_PATH) + AllTrim( SX2->X2_ARQUIVO ), .F. )

If ( cDriver == 'DBFCDX' )
	If ('CTREE' $ RealRdd() ) 
		If ( File( cIndice ) )
			lRet := CTDelFileIdxs( cIndice )
		EndIf
	Else 
		If ( File( cIndice ) )
			lRet:= MsErase( cIndice )	
		Endif	
	Endif
ElseIf ( cDriver == 'DBFCDX' .And. 'CTREE' $ RealRdd() ) .Or. ( cDriver == 'CTREECDX' )
	If ( File( cIndice ) )
		lRet := CTDelFileIdxs( cIndice )
	EndIf
ElseIf ( cDriver == 'BTVCDX' )
	If ( File( cIndice ) )
		lRet := BTVDropFileIdxs( cIndice ) 	
	EndIf
ElseIf ( cDriver == 'TOPCONN' )

	cTopArq	:= Upper(AllTrim(SX2->X2_ARQUIVO))
    
	DbSelectArea('SIX')
	DbSetOrder(1)
	DbSeek( cAlias )
    
	While ( ! Eof() ) .And. ( cAlias == SIX->INDICE )
		
        cIndice := cTopArq + AllTrim(Str(nOrdem))
		
		If ( TCCanOpen( cTopArq, cIndice ) )
        
			If ( TcSrvType() != 'AS/400' )
				If ( AllTrim( Upper( TcGetDb() ) ) == 'ORACLE' )
					cQuery := 'DROP INDEX ' + cIndice
				ElseIf ( AllTrim( Upper( TcGetDb() ) ) == 'POSTGRES' )
					cQuery := 'DROP INDEX ' + cIndice
				Else				
					cQuery := 'DROP INDEX ' + cTopArq + '.' + cIndice
				EndIf
				TcSqlExec( cQuery )  
			Else
				 lRet:=MsErase( cIndice )	
		    Endif
			
		Else
            lRet := .F.
		EndIf
		
		nOrdem ++
		DbSkip()
        
	End
	
	TcRefresh( cTopArq )

Else 
	If ( File(cIndice) )
		lRet := ( FErase( cIndice ) == 0 )
	EndIf
EndIf

If ( ! Empty( cOldAlias ) )
	DbSelectArea(cOldAlias)
EndIf

Return( lRet )





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX1 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX1()

Local aSX1   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX1	 := .F.
Local cTexto := ''


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX1 com as perguntas a serem criadas. Utilize a mesma ordem indicada na    ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 
 
dbSelectArea("SX1")
dbSetOrder(1)
dbSeek("APTM10    ")
While !EOF() .AND. Alltrim(SX1->X1_GRUPO) == "APTM10"
	RecLock("SX1",.F.,.T.)
	dbDelete()
	dbSkip()
EndDo


If (cPaisLoc == "BRA")

	aEstrut := {"X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE"}
		aAdd(aSX1,{"APTM10    ","01","Filial De ? "          ,"¿De Sucursal ?"       ,"From Branch ?",		 "mv_ch1","C",FWGETTAMFILIAL,0,0,"G","",			               "mv_par01","","","",         "2005","","","","","","","","","","","","","","","","","","","","","XM0",                               "S","",	  ".APTM1001.",""})
		aAdd(aSX1,{"APTM10    ","02","Filial Ate ?"          ,"¿A Sucursal ?"        ,"To Branch ?",  		 "mv_ch2","C",FWGETTAMFILIAL,0,0,"G","NaoVazio()",             "mv_par02","","","",         "2005","","","","","","","","","","","","","","","","","","","","","XM0",                               "S","",	  ".APTM1002.",""})
		aAdd(aSX1,{"APTM10    ","03","Nr. Processo De ?"     ,"¿De Nº Proceso ?"     ,"From Process No. ?",  "mv_ch3","C",6             ,0,0,"G","",                       "mv_par03","","","",         "2005","","","","","","","","","","","","","","","","","","","","","RE0",                               "S","",	  ".APTM1003.",""})
		aAdd(aSX1,{"APTM10    ","04","Nr. Processo Ate ?"    ,"¿A Nº Proceso ?"      ,"To Process No. ?",    "mv_ch4","C",6             ,0,0,"G","NaoVazio()",             "mv_par04","","","",         "2005","","","","","","","","","","","","","","","","","","","","","RE0",                               "S","",	  ".APTM1004.",""})
		aAdd(aSX1,{"APTM10    ","05","Data de Sentenca De ?" ,"¿De Fecha de Fallo ?" ,"From Law Suit Date ?","mv_ch5","D",8             ,0,0,"G","",                       "mv_par05","","","",         "2005","","","","","","","","","","","","","","","","","","","","","",                                  "S","",	  ".APTM1005.",""})
		aAdd(aSX1,{"APTM10    ","06","Data de Sentenca Ate ?","¿A Fecha de Fallo ?"  ,"To Law Suit Date ?",  "mv_ch6","D",8             ,0,0,"G","NaoVazio()",             "mv_par06","","","",         "2005","","","","","","","","","","","","","","","","","","","","","",                                  "S","",	  ".APTM1006.",""})
		aAdd(aSX1,{"APTM10    ","07","Matricula De ?"        ,"¿De Matricula ?"      ,"From Registration ?", "mv_ch7","C",6             ,0,0,"G","",                       "mv_par07","","","",         "2005","","","","","","","","","","","","","","","","","","","","","SRA",                               "S","",	  ".APTM1007.",""})
		aAdd(aSX1,{"APTM10    ","08","Matricula Ate ?"       ,"¿A Matricula ?"       ,"To Registration ?",   "mv_ch8","C",6             ,0,0,"G","NaoVazio()",             "mv_par08","","","",         "2005","","","","","","","","","","","","","","","","","","","","","SRA",                               "S","",	  ".APTM1008.",""})
		aAdd(aSX1,{"APTM10    ","09","Verba De ?"            ,"¿De Fondo ?"          ,"From Allowance ?",    "mv_ch9","C",3             ,0,0,"G","",                       "mv_par09","","","",         "2005","","","","","","","","","","","","","","","","","","","","","SRV",                               "S","",	  ".APTM1009.",""})
		aAdd(aSX1,{"APTM10    ","10","Verba Ate ?"           ,"¿A Fondo ?"           ,"To Allowance ?",      "mv_cha","4",3             ,0,0,"G","NaoVazio()",             "mv_par10","","","",         "2005","","","","","","","","","","","","","","","","","","","","","SRV",                               "S","",	  ".APTM1010.",""})
		aAdd(aSX1,{"APTM10    ","11","Centro de Custo De ?"  ,"¿De Centro de Costo ?","From Cost Center ?",  "mv_chb","C",20            ,0,0,"G","APTM10SX1PeriodValid()","mv_par11","","","",         "2005","","","","","","","","","","","","","","","","","","","","","CTT",                               "S","004", ".APTM1011.",""})
		aAdd(aSX1,{"APTM10    ","12","Centro de Custo Ate ?" ,"¿A Centro de Costo ?" ,"To Cost Center ?",    "mv_chc","C",20            ,0,0,"G","",                      "mv_par12","","","",         "2005","","","","","","","","","","","","","","","","","","","","","CTT",                               "S","004", ".APTM1012.",""})
		aAdd(aSX1,{"APTM10    ","13","Periodo ?"             ,"¿Periodo ?"           ,"Period ?",            "mv_chd","C",6             ,0,0,"G","",                       "mv_par13","","","",         "2005","","","","","","","","","","","","","","","","","","","","","RCFAPT",                            "S","",    ".APTM1013.",""})
		aAdd(aSX1,{"APTM10    ","14","Semana ?"              ,"¿Semana ?"            ,"Week ?",              "mv_che","C",2             ,0,0,"G","",                       "mv_par14","","","",         "2005","","","","","","","","","","","","","","","","","","","","","",                                  "S","",    ".APTM1014.",""})
		aAdd(aSX1,{"APTM10    ","15","Sobrepor Lancamentos ?","¿Sobrepor Asientos ?" , "?",                  "mv_chf","N",1             ,0,1,"C","NaoVazio()",             "mv_par15","Sim","Sim","Yes","2005","","Não","No","No","","","Nova Seq.","Nueva Seq.","New Seq.","","","","","","","","","","","","","S","",    ".APTM1015.",""})
	
Else
	aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM"  ,"X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO"   ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL",;
				"X1_GSC"    ,"X1_VALID"  ,"X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01"  ,"X1_VAR02"  ,"X1_DEF02"  ,;  
				"X1_DEFSPA2","X1_DEFENG2","X1_CNT02"  ,"X1_VAR03" ,"X1_DEF03"  ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03"  ,"X1_VAR04"  ,"X1_DEF04",;
				"X1_DEFSPA4","X1_DEFENG4","X1_CNT04"  ,"X1_VAR05" ,"X1_DEF05"  ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05"  ,"X1_F3"     ,"X1_GRPSXG","X1_PYME"}
//	Aadd(aSX1,{})
EndIf

dbSelectArea("SX1")
dbSetOrder(1)
For i:= 1 To Len(aSX1)
	If !Empty(aSX1[i][1])
		If !dbSeek(aSX1[i,1]+aSX1[i,2])
			lSX1 := .T.
			RecLock("SX1",.T.)
	   
			For j:=1 To Len(aSX1[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX1[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0033))
		EndIf
	EndIf
Next i

If lSX1
	cTexto += OemToAnsi(STR0034)+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX2 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXS com os arquivos a serem criadas. Utilize a mesma ordem indicada na     ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_DELET","X2_TTS","X2_UNICO","X2_PYME"}
	//aAdd(aSx2,{})
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
//	aAdd(aSX2,{})		
EndIf

dbSelectArea("SX2")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A partir de um registro do SX2, carrega informacoes para gravacao de novo registro: path, no. ³
//³ da empresa, modo de abertura. Neste exemplo, utilizou-se AF8.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX2->( dbSeek("SRA"))
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
			GPIncProc(OemToAnsi(STR0035))
		EndIf
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para alterar a chave unica do SX2                                     ³
//³ Altere "ALIAS" para o ALIAS do arquivo a ser alterado                                         ³
//³ Altere "X2_CHAVE_NOVA" para a nova chave unica do SX2                                         ³
//³ Altere "X2_CHAVE_ANTIGA" para a chave atual que se quer atualizar                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//lSX3 := CMPSXField("SX2", "SR4", "X2_UNICO",;
//								  "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_ANO+R4_MES+R4_TIPOREN",;
//								  "R4_FILIAL+R4_MAT+R4_CPFCGC+R4_CODRET+R4_MES+R4_TIPOREN")

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX3 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX3()

Local aSX3   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''   
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local lUpdate	:= .T.  
Local lCpoAnoBase:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

     aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID","X3_USADO","X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX","X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
			aAdd(aSx3,{"REP","01","REP_FILIAL","C",FWGETTAMFILIAL,0, "Filial",		"Sucursal",		"Branch",		"Filial",					"Sucursal",					"Branch",					Replicate("!",FWGETTAMFILIAL),'',														"€€€€€€€€€€€€€€€","",				"",			1,"„€","","","",	"",	"",		"",	"","","",			 "",		 "",			"","GdFieldGet('REP_INTEGR')<>'1'","","",		"","N","",""})
			aAdd(aSx3,{"REP","02","REP_PRONUM","C",6             ,0, "Proc. Num.",	"Proc.Numero",	"Lawsuit Nbr.",	"Numero do Processo",		"Numero del Processo",		"Lawsuit number",			"@!",				          'EXISPCPO("RE0",M->REP_PRONUM)',						"€€€€€€€€€€€€€€€","RE0->RE0_NUM",	"",			1,"‡€","","","",	"S","A",	"R","","","",			 "",		 "",			"","",								"","",		"","N","",""})
			aAdd(aSx3,{"REP","03","REP_DTLCTO","D",8             ,0, "DT.Lcto.",	"Fch.Asiento",	"Entry date",	"Dt. Lancto",				"Fecha de Asiento",			"Entry date",				"CTOD('  /  /  ')",	          'NAOVAZIO()',											"€€€€€€€€€€€€€€ ","DDATABASE",		"",			1,"‡€","","","",	"S","A",	"R","","","",			 "",		 "",			"","GdFieldGet('REP_INTEGR')<>'1' ","","", 		"","N","",""})
			aAdd(aSx3,{"REP","04","REP_DTSTCA","D",8             ,0, "Dt. Sentenca","Fch.Sentenc.",	"DecisionDate",	"Data Sentenca",			"Fecha Sentencia",			"Decision date",			"CTOD('  /  /  ')",	          'NAOVAZIO() .AND. REPDTSTCAVALID()',					"€€€€€€€€€€€€€€€","",				"",			1,"‡€","","","",	"S","A",	"R","","","",			 "",		 "",			"","",								"","",		"","N","",""})
			aAdd(aSx3,{"REP","05","REP_MAT   ","C",6             ,0, "Matricula",	"Matricula",	"Registration",	"Matricula",				"Matricula",				"Registration",				"@!",				          'EXISTCPO("SRA",M->REP_MAT)    .And.  REPMATVALID()',	"€€€€€€€€€€€€€€°","RepMatRel()",	"SRAPT3",		1,"‡€","","","",	"",	"",		"",	"","","",			 "",		 "",			"","RepSx3When()",					"","",		"","N","",""})
			aAdd(aSx3,{"REP","06","REP_FILFUN","C",FWGETTAMFILIAL,0, "Filial Func.","Sucursal Emp",	"Empl. Branch",	"Filial do Funcionario",	"Empleado Sucursal",		"Employee´s Branch",		Replicate("!",FWGETTAMFILIAL),'',														"€€€€€€€€€€€€€€ ","",				"",			1,"şA","","","",	"N","V",	"R","","","",			 "",		 "",			"","",								"","",		"","","",""})
			aAdd(aSx3,{"REP","07","REP_PERIOD","C",6             ,0, "Per. Pagto",	"Per. Pago",	"Pymnt Period",	"Periodo de Pagto Folha",	"Per. de Pago Plan. de Hab","Payroll payment period",	"@r 99/9999",		          'REPPERIODVLD()',										"€€€€€€€€€€€€€€°","REPPERIODREL()",	"RCFAPT",	1,"‡€","","","",	"S","A",	"R","","","",			 "",		 "",			"","RepSx3When()",					"","",		"","N","",""})
			aAdd(aSx3,{"REP","08","REP_PD    ","C",3             ,0, "Verba",		"Concepto",		"Item",			"Verba Pgto.Folha",			"Concep. Pago.Pl. Hab.",	"Payroll payment item",		"999",				          'EXISTCPO("SRV",M->REP_PD)',							"€€€€€€€€€€€€€€°","",				"SRV",		1,"‡€","","","",	"",	"A",	"R","","","",			 "",		 "",			"","RepSx3When()",					"","",		"","N","",""})
			aAdd(aSx3,{"REP","09","REP_VALOR ","N",12            ,2,"Valor",		"valor",		"Amount",		"Valor Pagto",				"Valor del Pago",			"Amount paid",				"@E 999,999,999.99",          'POSITIVO()',											"€€€€€€€€€€€€€€ ","",				"",			1,"†€","","","",	"S","A",	"R","","","",			 "",		 "",			"","GdFieldGet('REP_INTEGR')<>'1'",	"","",		"","N","",""})
			aAdd(aSx3,{"REP","10","REP_CC    ","C",9             ,0, "C. Custo",	"C. Costo",		"Cost center",	"Centro de Custo",			"Centro de Costo",			"Cost center ",				"@!",				          'EXISTCPO("CTT",M->REP_CC)',							"€€€€€€€€€€€€€€°","REPCCREL()",		"CTT",		1,"‡€","","","",	"S","A",	"R","","","",			 "",		 "",			"","GdFieldGet('REP_INTEGR')<>'1'",	"","004",	"","N","",""})
			aAdd(aSx3,{"REP","11","REP_INTEGR","C",1             ,0, "Integracao",	"Integracion",	"Integration",	"Integracao Folha",			"Integracion Planilla",		"Integration with Payroll",	"@!",				          'PERTENCE("12")',										"€€€€€€€€€€€€€€ ","",				"",			1,"†€","","","U",	"S","A",	"R","","","1=SIM;2=NAO","1=SI;2=NO","1=YES;2=NO",	"","",								"","",		"","S","",""})

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])	
			RecLock("SX3",.T.)
		Else	
			RecLock("SX3",.F.)
			If  Alltrim(Upper(aSX3[i][1])) == "R2_ANOBASE"
				lCpoAnoBase:= .T.
			Endif	
		Endif
		For j:=1 To Len(aSX3[i])		
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()        
		MsUnLock()
		lSX3	:= .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		GPIncProc(OemToAnsi(STR0036))
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilize o trecho abaixo para alterar registros ja existentes no SX3. Altere NOME_DO_CAMPO     ³
//³ para o campo que se quer manipular.                                                           ³
//³ Para alterar conteudos dos campos do SX3 utilize a funcao CMPSX3Field() -> Validacoes, Combos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//If SX3->(dbSeek("NOME_DO_CAMPO")) .And. ALLTRIM(SX3->X3_RELACAO)=="2"
//	RecLock("SX3",.F.)
//	SX3->X3_RELACAO := '"2"'
//	MsUnlock()
//EndIf


/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O exemplo abaixo alterara o combo-box e o valid do campo "NOME_DO_CAMPO". Obs: Altere         ³
//³ "NOME_DO-CAMPO" para o campo que se quer manipular. Ex: E5_DOCUMEN                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CMPSX3Field("NOME_DO_CAMPO", "X3_VALID"	 , 'Pertence("123456")')
CMPSX3Field("NOME_DO_CAMPO", "X3_CBOX"	 , '1=50%/50%;2=0%/100%;3=Rateado;4=Necessidade;5=Apropriacao;6=Rateio Aprop.')
CMPSX3Field("NOME_DO_CAMPO", "X3_CBOXSPA", '1=50%/50%;2=0%/100%;3=Prorrateado;4=Necesidad;5=Atribucion;6=Pror. Atribucion')
CMPSX3Field("NOME_DO_CAMPO", "X3_CBOXENG", '1=50%/50%;2=0%/100%;3=Prorated;4=Necessity;5=Apportion;6=Apportion Prorated')

*/
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX5 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX5()

Local aSX5   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX5	 := .F.
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX5 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
	//Aadd(aSX5,{})	
Else
	aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}
//	Aadd(aSX5,{})
EndIf

dbSelectArea("SX5")
dbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])	
			lSX5	:= .T.
			RecLock("SX5",.T.)
	   
			For j:=1 To Len(aSX5[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()        
			
			GPIncProc(OemToAnsi(STR0038))
			
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX6 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX6()

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX6 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
				"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
//	Aadd(aSX6,{})					
Else
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
				"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
//	Aadd(aSX6,{})					
EndIf

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0039))
		EndIf
	EndIf
Next i

If lSX6
	cTexto := OemToAnsi(STR0040)+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX7 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX7()


Local aSX7    := {}
Local aEstrut := {}
Local i       := 0
Local j       := 0



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX7 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (cPaisLoc == "BRA")
	aEstrut := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC","X7_PROPRI"}
	//aAdd(aSX7,{})
Else
	aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
//	Aadd(aSX7,{})	
EndIf                        

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
	   
			For j:=1 To Len(aSX7[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0041))
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSXA ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CMPAtuSXA()

Local aSXA   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local aSX3	 := {}
Local nCont		 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXA com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (cPaisLoc == "BRA")
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
//	Aadd(aSXA,{})
Else
	aEstrut:= {"XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"}
//	Aadd(aSXA,{})
EndIf	

dbSelectArea("SXA")
dbSetOrder(1)
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1])
		If !dbSeek(aSXA[i,1]+aSXA[i,2])
			RecLock("SXA",.T.)
			For j:=1 To Len(aSXA[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0042))
		EndIf
	EndIf
Next i

aSX3 := {}
                
dbSelectArea("SX3")
dbSetOrder(2)
For nCont := 1 to Len(aSX3)
	If dbSeek(aSX3[nCont][1])
		RecLock("SX3",.F.)
		SX3->X3_FOLDER := aSX3[nCont][2]
		MsUnlock()
	EndIf
Next

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSXB ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSXB()

Local aSXB   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem deletados. Utilize a mesma ordem indicada na     ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

If (cPaisLoc == "BRA")
	//Alteracao de SXB que ja existia
	aAdd(aSXB,{"SRA   ", "5", "02",  "  ",	"",			   	"",				"", 			"SRA->RA_FILIAL" })
Else
	Aadd(aSXB,{})
EndIf	

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.F.,.T.)
			dbDelete()			
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0043))
		EndIf
	EndIf
Next i

aSXB := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSXB com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSXB,{"SRAPT3", "1", "01",  "DB",	"Funcionários",			   	"Empleados",			"Employees"   ,	"SRA" 			 })
aAdd(aSXB,{"SRAPT3", "2", "01",  "01",	"Matrícula"   ,			   	"Matricula", 			"Registration",	"" 				 })
aAdd(aSXB,{"SRAPT3", "2", "02",  "02",	"Nome"		  ,			   	"Nombre"   , 			"Name"        ,	"" 				 })
aAdd(aSXB,{"SRAPT3", "4", "01",  "01",	"Filial"	  ,			   	"Sucursal" , 			"Branch"      ,	"SRA->RA_FILIAL" })
aAdd(aSXB,{"SRAPT3", "4", "01",  "02",	"Matrícula"	  ,			   	"Matricula", 			"Registration",	"SRA->RA_MAT"    })
aAdd(aSXB,{"SRAPT3", "4", "01",  "03",	"Nome"		  ,				"Nombre"   , 			"Name"        ,	"SRA->RA_NOME"   })
aAdd(aSXB,{"SRAPT3", "4", "02",  "05",	"Filial"	  ,			   	"Sucursal" , 			"Branch"      ,	"SRA->RA_FILIAL" })
aAdd(aSXB,{"SRAPT3", "4", "02",  "06",	"Nome"		  ,			   	"Nombre"   , 			"Name"        ,	"SRA->RA_NOME"   })
aAdd(aSXB,{"SRAPT3", "4", "02",  "07",	"Matrícula"   ,			   	"Matricula", 			"Registration",	"SRA->RA_MAT"    })
aAdd(aSXB,{"SRAPT3", "5", "01",  "  ",	""            ,			   	""         , 			""            ,	"SRA->RA_MAT"    })
aAdd(aSXB,{"SRAPT3", "5", "02",  "  ",	""            ,			   	""         , 			""            ,	"SRA->RA_FILIAL" })
aAdd(aSXB,{"SRAPT3", "6", "01",  "  ",	""            ,			   	""         , 			""            ,	"fChkAcesso()"   })
aAdd(aSXB,{"SRAPT3", "7", "01",  "  ",	""            ,			   	""         , 			""            ,	"IF(.T.,'" + Space(FWGETTAMFILIAL) + "','" + Space(FWGETTAMFILIAL) + "')"   })
aAdd(aSXB,{"SRAPT3", "7", "02",  "  ",	""            ,			   	""         , 			""            ,	"IF(.T.,'" + Replicate('Z', FWGETTAMFILIAL) + "','" + Replicate('Z', FWGETTAMFILIAL) + "')"   })

dbSelectArea("SXB")
dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0043))
		EndIf
	EndIf
Next i

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPAtuSX9 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX9                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CMPAtuSX9()

Local aSX9   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX9 com os relacionamentos a serem criados. Utilize a mesma ordem indicada na  ³
//³ matriz aEstrut                                                             		                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA")
	aEstrut := {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
//  aAdd(aSx9,{})
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
//	Aadd(aSXB,{})
EndIf	

dbSelectArea("SX9")
//dbSetOrder(1) // X9_DOM 
dbSetOrder(2) // X9_CDOM + X9_DOM

For i:= 1 To Len(aSX9)
	If !Empty(aSX9[i][1])
		If !dbSeek(aSX9[i,3]+aSX9[i,1] )	
			RecLock("SX9",.T.)
	   
			For j:=1 To Len(aSX9[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			GPIncProc(OemToAnsi(STR0044))
		EndIf
	EndIf
Next i
Return(.T.)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPSX3FIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo do SX3                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cField      - campo do Protheus a ser atualizado            ³±±
±±|          ³ cSX3Field   - campo do SX3 a ser atualizado                 ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Static Function CMPSX3Field(cField, cSX3Field, uNewValue, uTestValue)

//Return CMPUpdField("SX3", 2, cField, cSX3Field, uNewValue, uTestValue)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPSXFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada             ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                 ³±±
±±|          ³ cField      - campo a ser atualizado                       ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                     ³±±
±±|          ³ uTestValue  - valor de teste                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                        ³±±
±±³          ³ .F., caso contrário                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPSXField(cAlias, cIndexKey, cField, uNewValue, uTestValue)
Return CMPUpdField(cAlias, 1, cIndexKey, cField, uNewValue, uTestValue)


lSX3 := CMPSXField("SX2", "AE2", "X2_UNICO", "AE2_FILIAL+AE2_COMPOS+AE2_ITEM+AE2_PRODUT+AE2_RECURS",;
                  "AE2_FILIAL+AE2_COMPOS+AE2_ITEM")



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPUpdFIELD³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza um determinado campo de uma tabela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias      - alias da tabela a ser atualizada              ³±±
±±|          ³ cIndexKey   - índice de pesquisa utilizado                  ³±±
±±|          ³ cField      - campo a ser atualizado                        ³±±
±±|          ³ uNewValue   - novo valor a ser gravado                      ³±±
±±|          ³ uTestValue  - valor de teste                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CMPUpdField(cAlias, nOrder, cIndexKey, cField, uNewValue, uTestValue)
Local aArea       := (cAlias)->(GetArea())
Local lRet        := .F.
Local nFieldPos   := 0
Local aStruct     := {}
Local nPosField   := 0
Local uValueField := 0

	dbSelectArea(cAlias)
	(cAlias)->(dbSetOrder(nOrder))

	// verifica se o registro existe no alias
	If !(cAlias)->(dbSeek(cIndexKey))
		RestArea(aArea)
		Return lRet	
	EndIf
	
	// verificar se o campo existe no alias
	nFieldPos := (cAlias)->(FieldPos(cField))
	
	If nFieldPos == 0
		RestArea(aArea)
		Return lRet
	EndIf

	// teste por valor
	If uTestValue == Nil
	
		// se o teste nao existe altera o valor
		RecLock(cAlias, .F.)
		(cAlias)->(FieldPut(nFieldPos, uNewValue))
		MsUnlock()
		RestArea(aArea)							
		lRet := .T.
	Else
 
		uValueField := (cAlias)->(FieldGet(nFieldPos))
			
		aStruct := (cAlias)->(dbStruct())
		nPosFIELD := aScan( aStruct ,{|aField|Alltrim(Upper(aField[1])) == Alltrim(Upper(cField)) } )
		If nPosFIELD >0 
			
			// se for caracter deve retirar os brancos e maiusculas antes de comparar.
			If aStruct[nPosFIELD][2] == "C"
				uValueField := AllTrim(Upper(uValueField))
				uTestValue  := AllTrim(Upper(uTestValue))
			EndIf
		EndIf
			
		// se o teste existe, testa e altera o valor  		
		If uTestValue == uValueField
			RecLock(cAlias, .F.)
			(cAlias)->(FieldPut(nFieldPos, uNewValue))
			MsUnlock()

			RestArea(aArea)							
			lRet := .T.
		EndIf
	EndIf
	RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CMPZAP	 ³ Autor ³ Generico              ³ Data ³  / /     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpar os Dados de uma deterinada Tabela		               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aAlias      - Array com os Alias a ser Limpo				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function CMPZap(aAlias)
Local nZ 	:= 0
Local lRet  := .T.


If Len(aAlias) > 0

	For nZ := 1 To Len(aAlias)
		dbSelectArea(aAlias[nz])   
		If Ma280Flock(aAliaS[nz])           // Abre Arquivo Exclusivo
			Zap                        // Limpa Arquivo              
		Else
			lRet := .F.	
		Endif	
		dbCloseArea()
	Next nZ
Endif
Return(lRet)		

//__________________________________________________________________________________
                                                                                     
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcMenu	 ³ Autor ³ Equipe RH             ³ Data ³  08/02/06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui nova opcao de menu					               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Ver parametros enviados									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T., se a gravação foi bem sucedida                         ³±±
±±³          ³ .F., caso contrário                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function ProcMenu()
Local aMenuInc	:={}
Local cTexto	:=""
Local nX    	:=0
aLog:={}

//Inclusao no Menu

//aadd(aMenuInc,{10,{"Cadastros","Archivos","Files"},"",,,"07"}) //Cadastros
//aadd(aMenuInc,{10,{"Contrib. Patronais","Contrib. Patronais","Contrib. Patronais"},"Cadastros","GPEA650",{"RCT"},"07"}) 	//Item Menu Cadastros
//aadd(aMenuInc,{40,{"R.a.i.s","R.a.i.s","R.a.i.s"},"",,,"07"}) //Grupo Rais
//aadd(aMenuInc,{40,{"Gerar Horas Efetivas","Gerar Horas Efetivas","Gerar Horas Efetivas"},"R.a.i.s.","U_GPEHRSEF",{"SRD"},"07"}) 	//Item Menu Grupo Rais

AtuMenu(aMenuInc)
For nX := 1 to Len(aLog)
	cTexto+=aLog[nX]+chr(13)+CHR(10)
Next i
Return cTexto

//Atualizacao de Menus
Static Function BuildRecur( aXnu, oTree1, i, nTipo, lNoSon, nSkip )
Local nI
Local nX
Local nK
Local cTitle
Local cFolder
Local cTipo
Local aReg
Local cAlias
Local cCargo
Local cFather
//Novas
Default lNoSon	:= .F.   
Default i		:= 1
Default nTipo	:= 1
Default nSkip	:= 0
Default aMenus	:= {}

For nI := 1 To Len( aXnu )
	nNext 	:= nNext + 1
	cTipo	:= StrZero(nTipo,1)+"0"
	If ( ValType( aXnu [nI][3] ) == 'A' )
		cFather := If(Len(aFathers)>0,aFathers[Len(aFathers)],StrZero(nI,1)+"0")
		lNoSon	:= Ascan( aXnu[nI][3], {|x| ValType(x[3]) == "A" } ) == 0
		nSkip 	+= 1
		cCargo  := cTipo+StrZero(nNext,6,0)
		aReg := {Str(nTipo,1)+"0",;
				 {Padr(aXnu[nI][1][1],25),Padr(aXnu[nI][1][2],25),Padr(aXnu[nI][1][3],25)},;
				 Space(10),;
				 Space(90),;
				 Space(10),;
				 Space(02),;
				 cCargo,;
				 cFather,;
				 i,;
				 "",;
				 1}
		aReg[10] := StrZero(i,6,0)+aReg[7]
		Aadd(aMenus,Aclone(aReg))
		cFather := cCargo
		Aadd( aFathers, cFather )
		BuildRecur( aXnu [nI][3],, i, nTipo, lNoSon, @nSkip )
		Adel( aFathers, Len(aFathers) )
		ASize( aFathers, Len(aFathers)-1 )
	Else
		cFather := aFathers[Len(aFathers)]
		cAlias := aXnu[nI,2]
		For nX:=1 To Len(aXnu[nI,4])
			cAlias += aXnu[nI,4,nX]
		Next nX
		aReg := {Str(nTipo,1)+"0",;
				 {Padr(aXnu[nI][1][1],25),Padr(aXnu[nI][1][2],25),Padr(aXnu[nI][1][3],25)},;
				 aXnu [nI][3],;
				 cAlias,;
				 aXnu [nI][5],;
				 aXnu [nI][6],;
				 cTipo+StrZero(nNext,6,0),;
				 cFather,;
				 i,;
				 "",;
				 aXnu [nI][7]}
		aReg[10] := StrZero(i,6,0)+aReg[7]
		If !Empty(cFather)
			aReg[8] := cFather
		EndIf
		Aadd(aMenus,Aclone(aReg))
	EndIf
Next

Return

Static Function AtuMenu(aMenuInc)
Local cStartPath	:= GetSrvProfString("Startpath","")
Local nI			:=1 
Local nX			:=1 
Local cFile 		:= cStartPath+If(Right(cStartPath,1)=="\","","\")+"SIGAAPT.XNU"
Local i				:=3
Local cAlias		:=""
Local cAcesso		:=""
Local nEnd 			:=0
Local cDescFather	:=""
Local cProg			:=""
Local aAlias		:={}

Private nNext		:=0
Private aNewMnu		:={}
Private cTab		:= Chr(9)

aXnu := XNULoad( cFile )
For nI := 1 To Len( aXnu )
	If ( ValType( aXnu [nI][3] ) == 'A' )
		cCargo := Padr("@"+StrZero(i,3,0)+StrZero(nI,1)+"0",10)
 		cFather := StrZero(nI,1)+"0"
 		Aadd( aFathers, cFather )
		BuildRecur( aXnu [nI][3],, i, nI )
	Else
		cCargo := StrZero(i,1)+"0"+StrZero(nNext,6,0)
	EndIf
Next nI
aAdd(aLog,"Opcoes de Menu:")
For nI:=1 to Len(aMenuInc)
	cAcesso		:=""
	cAlias		:=""
	nTipo		:=aMenuInc[nI][1]
	aItemMenu	:=Aclone(aMenuInc[nI][2])
	cDescFather	:=If(aMenuInc[nI][3]=Nil,"",aMenuInc[nI][3])
	cProg		:=If(aMenuInc[nI][4]=Nil,"",aMenuInc[nI][4])
	aAlias		:=aMenuInc[nI,5]
	cModulo		:=aMenuInc[nI,6]
	If Valtype(aAlias)=="A".AND.Len(aAlias)>0
		cAcesso	:="xxxxxxxxxx"
		cAlias	:="E"
		For nX:=1 To Len(aAlias)
		   cAlias += aAlias[nX]
		Next nX
	EndIf
    //Verifica se a opcao ja existe no Menu
	If (nPosFather:=Ascan(aMenus,{|x| AllTrim(Upper(x[2,1])) == Alltrim(Upper(Padr(aItemMenu[1],25))).AND.Alltrim(Upper(cProg))==Alltrim(Upper(x[3]))}))>0
       Loop
    EndIf   
	nNext++
	//Determinara o sequencia do Pai (GRUPO) atraves do Nome informado
	cFather	:=StrZero(nTipo,2)
	If (nPosFather:=Ascan(aMenus,{|x|  AllTrim(Upper(x[2,1])) == Alltrim(Upper(cDescFather)) }))>0
		If Empty(aMenus[nPosFather,3]).AND.Strzero(nTipo,2)==aMenus[nPosFather,1]
			cFather	:=aMenus[nPosFather,7]
		Else
			cFather	:=aMenus[nPosFather,8]
		EndIf	
	EndIf
	//criando a estrutura da nova opcao de menu
	aReg := {;
	StrZero(nTipo,2)														,;  //01-Grupo de Menu
	{Padr(aItemMenu[1],25),Padr(aItemMenu[2],25),Padr(aItemMenu[3],25)}	,;  //02-Item de menu nos 3 idiomas {Porugues, Espanhol, Ingles}
	Upper(cProg)															,;  //03-Programa que ira executar
	cAlias																	,;  //04-Enable+ Lista de Alias
	cAcesso																	,;  //05-Lista de opcao do browse
	cModulo																	,;	//06-Codigo do modulo
	Strzero(nTipo,2)+StrZero(nNext,6,0)							     	,;  //07-Grupo do Menu+Sequencia de linha
	cFather																	,;	//08-Nivel do Menu Pai
	i																		,;	//09-Fixo 3
	StrZero(i,6,0)+StrZero(nTipo,2)+StrZero(nNext,6,0)						,;	//10-????																		,;
	1																		 } 	//11-Tipo do Menu sempre 1
	
	//Adicionando a nova opcao no 
	Aadd(aMenus,Aclone(aReg))
	aAdd(aLog,"              "+Padr(aItemMenu[1],25))
Next nI
aMenus 	:= Asort(aMenus,,,{|x,y| x[7]<y[7]})

For nI:=1 to Len(aMenus)
	cNext	:=aMenus[nI,7]
	cFather	:=aMenus[nI,8]
	Aadd(aNewMnu,Aclone(aMenus[nI]))
	nLen := Len(aNewMnu)
	aNewMnu[nI][7]	 := Empty(aMenus[nI][3])
	aNewMnu[nI][8] 	 := cNext
	aNewMnu[nI][9]	 := cFather
	aNewMnu[nI][10]	 := .F.
Next nI
BuildXNU( cFile, aMenus )
Return nil

Static Function BuildXNU( cFile, aNewXNU )
Local i
Local nHdl
Local bSeek
Local cBackup
Local nBytes := 0
Local aTipos := {"10","20","30","40"}
Local cArquivo
Local cDir
Local nAt
Local aStruct
Local cTab	:= Chr(9)
aStruct:= 	{	{ "&Atualizaçoes","&Actualizaciones", "&Updates" },;
				{ "&Consultas", "&Consultas", "&Queries" },;
				{ "&Relatorios", "&Informes", "&Reports" },;
				{ "&Miscelanea", "&Miscelanea", "&Miscellaneous" }}

nAt := At( '.', cFile )
If nAt > 0
	cArquivo := Subs(Upper(cFile), 1, nAt -1 ) + RetExtMnu()
Else
	cArquivo := AllTrim(Upper(cFile)) + RetExtMnu()
EndIf
//cria backup do arquivo
cBackup := StrTran(cArquivo,".X",".#")
Frename(cArquivo,cBackup)

//cria e verifica se houve sucesso
nHdl := Fcreate(cArquivo)
If nHdl < 0
	MsgAlert("Não foi possível criar o arquivo "+cArquivo+" .","Atenção") //"Não foi possível criar o arquivo " # "Atenção"
	aAdd(aLog,"Não foi possível criar o arquivo "+cArquivo+" .")
Else

	FWrite( nHdl, '<ApMenu>' + CRLF )
	FWrite( nHdl, cTab + '<DocumentProperties>' + CRLF )
	FWrite( nHdl, cTab + cTab + '<Module>'+Subs(Upper(cFile), 1, At( '.', cFile ) -1 )+'</Module>' + CRLF )
	FWrite( nHdl, cTab + cTab + '<Version>7.10</Version>' + CRLF )
	FWrite( nHdl, cTab + '</DocumentProperties>' + CRLF )
	For i := 1 To Len(aTipos)
		FWrite( nHdl, cTab + '<Menu Status="Enable">' + CRLF )
		FWrite( nHdl, cTab + '	<Title lang="pt">'+aStruct[i][1]+'</Title>' + CRLF )
		FWrite( nHdl, cTab + '	<Title lang="es">'+aStruct[i][2]+'</Title>' + CRLF )
		FWrite( nHdl, cTab + '	<Title lang="en">'+aStruct[i][3]+'</Title>' + CRLF )
	
		bSeek := &("{|x| x[9] == '"+aTipos[i]+"'}" )
		SearchWriteItem(nHdl,bSeek,2)
		
		FWrite( nHdl, cTab + '</Menu>' + CRLF )

	Next
	FWrite( nHdl, '</ApMenu>' + CRLF )
	Fclose(nHdl)
	DbCommit()
	aAdd(aLog,"Criado o arquivo de menu :"+cArquivo+" .")
EndIf
Return

Static ;
Function SearchWriteItem(nHdl,bSeek,nTabs)
Local nStart := 1
Local nPos := 0
Local nEnd := Len(aNewMnu)
Local bBlock
Local cBuffer
Local aGroups := {}
Local nWrite := 0
Local lHasGroup := .F.
Local cStatus	:= ""
Local nJ

Local cTable

While ( nPos := Ascan(aNewMnu,bSeek,nStart)) > 0
	If ( aNewMnu[nPos][7] )
		
		FWrite( nHdl, Replicate(cTab, nTabs) + '<Menu Status="Enable">' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="pt">' + Capital(AllTrim(aNewMnu [nPos][2][1])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="es">' + Capital(AllTrim(aNewMnu [nPos][2][2])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="en">' + Capital(AllTrim(aNewMnu [nPos][2][3])) + '</Title>' + CRLF )
		
		Aadd(aGroups,aNewMnu[nPos][8])
        bBlock := &("{|x| x[9] == '"+aNewMnu[nPos][8]+"'}")
		SearchWriteItem(nHdl,bBlock,nTabs+1)
		
		FWrite( nHdl, Replicate(cTab, nTabs) + '</Menu>' + CRLF )
		
    ElseIf ( Ascan(aGroups,{|x| x == aNewMnu[nPos][9]}) == 0 )
		
		cStatus := Subs(aNewMnu[nPos][4],1,1)
		FWrite( nHdl, Replicate(cTab, nTabs) + '<MenuItem Status="'+If(cStatus=="D",'Disable',If(cStatus=="H",'Hidden','Enable'))+'">' + CRLF )		
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="pt">' + Capital(AllTrim(aNewMnu [nPos][2][1])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="es">' + Capital(AllTrim(aNewMnu [nPos][2][2])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Title lang="en">' + Capital(AllTrim(aNewMnu [nPos][2][3])) + '</Title>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Function>' + AllTrim(aNewMnu [nPos][3]) + '</Function>' + CRLF )
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Type>' + AllTrim( Str(aNewMnu [nPos][11]) ) + '</Type>' + CRLF )
		
		For nJ := 2 To Len( aNewMnu [nPos][4] ) Step 3
		
			cTable := Subs( aNewMnu [nPos][4], nJ, 3 )
			
			If ( cTable == '...' )
                Exit
			Else
				FWrite( nHdl, Replicate(cTab, nTabs) + '	<Tables>' + cTable + '</Tables>' + CRLF )		
			EndIf
		
		Next
		
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Access>' + aNewMnu [nPos][5] + '</Access>' + CRLF )		
		FWrite( nHdl, Replicate(cTab, nTabs) + '	<Module>' + aNewMnu [nPos][6] + '</Module>' + CRLF )		
   		FWrite( nHdl, Replicate(cTab, nTabs) + '</MenuItem>' + CRLF )
		
	EndIf
	
	nStart := nPos+1
	If ( nStart > nEnd )
		Exit
	EndIf
End
Return nWrite
