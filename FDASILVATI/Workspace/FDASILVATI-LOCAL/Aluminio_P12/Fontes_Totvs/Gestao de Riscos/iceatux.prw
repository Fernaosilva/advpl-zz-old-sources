#INCLUDE "FIVEWIN.CH"
#INCLUDE "ICEATUX.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ATUXICE        ³Autor³                      ³Data³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o Modulo SIGAICE			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ATUXICE ()									              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATUXICE()
Local cSavNumEmp := cNumEmp
Local cSavEmpAnt := cEmpAnt
Local cSavFilAnt := cFilAnt
Local cPath      := " "
Local aAreaSX2   := " "              


aAreaSX2 := SX2->(GetArea())
SX2->(dbSetOrder(1))
SX2->(dbSeek("IC1"))
cPath := AllTrim(SX2->X2_PATH)
RestArea(aAreaSX2)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia dos campos principais a serem utiliza- ³
//³ dos.  														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAreaSX3 := SX3->(GetArea())
SX3->(dbSetOrder(2))
lRoda := (SX3->(dbSeek("ICD_OBJCON"))  .And. SX3->(dbSeek("IC9_TEMTAB")) .And. SX3->(dbSeek("IC6_CODFUN")))
RestArea(aAreaSX3)

If lRoda
	Return(NIL)
EndIf

//DbSelectArea("SX3")
//If 	ICA->(FieldPos("ICA_CANCQT"))>0 .And. ICD->(FieldPos("ICD_CODACA"))>0 .And.;
//	ICD->(FieldPos("ICD_REVACA"))>0 .And. ICD->(FieldPos("ICD_OBJCON"))>0 .And.; 
//	IC9->(FieldPos("IC9_TEMTAB"))>0 .And. IC9->(FieldPos("IC9_TABELA"))>0 .And.;
//	IC6->(FieldPos("IC6_CODFUN"))>0 .And. IC6->(FieldPos("IC6_FUNBAS"))>0 .And.;
//	IC6->(FieldPos("IC6_CODFOR"))>0 .And. IC6->(FieldPos("IC6_FORMUL"))>0      
//	Return(NIL)
//EndIf	
If !ApMsgNoYes(STR0001+chr(13)+;	// "ANTES DA ATUALIZACAO DEVE SER FEITO UM BACKUP DOS DICIONARIOS"
             STR0002+CHR(13)+CHR(13)+;	// "E BASE DE DADOS."
			 STR0003+chr(13)+;	// "Implementacao de melhorias, no modulo de Gestao de Riscos"
             STR0004+chr(13)+;	// "para tanto, e necessaria a atualizacao das tabelas de"
             STR0005+chr(13)+;	// "dados envolvidas. Esse procedimento - compatibilizacao das tabelas - deve ser"
             STR0006+chr(13)+;	// "executado com acesso exclusivo, isto e, o sistema nao pode estar em uso por"
             STR0007+chr(13)+;	// "outro usuario. Se houver um grande volume de dados, o tempo de processamento"
             STR0008+chr(13)+;	// "para atualizacao podera ser demorado, portanto, e recomendavel que esta"
             STR0009+chr(13)+chr(13)+; //"atualizacao seja executada durante o periodo em que o sistema nao seja utilizado."
		     STR0015+chr(13)+;	// "FACA O BACKUP DA TABELA ICD*** SE ELA CONTER DADOS... "             
			 STR0010,STR0011)	// "Deseja iniciar a compatibilizacao das Tabelas ?" ### "Atencao"
	Final(STR0012)	// "Atualizacao do modulo Gestão de Riscos sera necessaria!"
Endif

dbCloseAll() //Fecha todos os arquivos na area corrente

//Abre o SIGAMAT.EMP em modo exclusivo
If !QlyOpenSM0()
	__Quit()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o dicionario de dados compatibilizando a base de da ³
//³ para todas as empresas criadas.							     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AtuDicICE(cPath)

dbCloseAll() //Fecha os arquivos abertos na area corrente                        

//Abre o SIGAMAT.EMP
OpenSm0()
dbGoTop()
While !SM0->(Eof())           
    
	//Salva a empresa+filial selecionada anteriormente
	cEmpAnt := SM0->M0_CODIGO
	cFilAnt := SM0->M0_CODFIL
       
	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO,SM0->M0_CODFIL,,,,,{"SX5"})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Compatibiliza os arquivos de dados para utilizacao do SigaICE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgRun(STR0013+SM0->M0_CODIGO,,{||CursorWait(),ICEAtuxSX5(),CursorArrow()}) //"Aguarde!!! Atualizando Tabelas utilizadas no modulo Gestao de Riscos na Empresa : " 
	
	SM0->(dbSeek(Soma1(SM0->M0_CODIGO),.T.))
	nRecno := SM0->(Recno())
	RpcClearEnv()

	//Fecha os arquivos da empresa atualizada	
	dbCloseAll()
	
	//Abre novamente o SIGAMAT.EMP e posiciona no proximo registro
	OpenSm0()
	SM0->(dbGoTo(nRecno))
	                     
	//Ajusta as Ordens do SX3
	///AjustaOrdSX() ajustar funcao
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a abertura da empresa acessada pelo usuario.		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbCloseAll()                             
__CInternet  := NIL
LMSFINALAUTO := .F.

//Restaura as variaveis utilizadas na manipulacao da empresa+filial
cNumEmp := cSavNumEmp 
cEmpAnt := cSavEmpAnt 
cFilAnt := cSavFilAnt
   
Final(STR0014)       

Return(NIL)
                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuDicICE    ³Autor³Paulo Emidio de Barros³ Data ³04/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza o dicionario de dados							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AtuDicICE()    											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuDicICE(cPath)
Local aSX2     := {} 
Local aSIX     := {}
Local aSX3     := {}
Local aSXB     := {}
Local aSX7     := {}
Local cLastEmp := " "
Local aAreaSX2   := " "                
                  
//Estrutura do SX2 a ser atualizada
Aadd(aSX2,{"ICQ",cPath,"PONTOS DE CONTROLE"," "," ","C"," "})
Aadd(aSX2,{"ICR",cPath,"PTOS DE CONTROLE NAS PERGUNTAS"," "," ","C"," "})
Aadd(aSX2,{"ICS",cPath,"OBJETIVO DE CONTROLE"," "," ","C"," "})
Aadd(aSX2,{"ICT",cPath,"EVIDENCIAS"," "," ","C"," "})
Aadd(aSX2,{"ICU",cPath,"EVIDENCIAS X QUESTAO"," "," ","C"," "})   

//Estrutura do SINDEX a ser atualizada
// Inclusoes
Aadd(aSIX,{"ICQ","1","ICQ_FILIAL+ICQ_PONTO"                                                              ,"Ponto"," "," ","S"," "})
Aadd(aSIX,{"ICR","1","ICR_FILIAL+ICR_CODPQ+ICR_CODQT+ICR_PROCES+ICR_OBJCON+ICR_CODQST+ICR_MAT+ICR_PONTO" ,"Pesquisa + Processo + Sub-Processo + Obj. Control + Questao + Pesquisa"," "," ","S"," "})
Aadd(aSIX,{"ICR","2","ICR_FILIAL+ICR_PONTO"                                                              ,"Ponto"," "," ","S"," "})
Aadd(aSIX,{"ICS","1","ICS_FILIAL+ICS_CODPQ+ICS_CODQT+ICS_PROCES+ICS_OBJCON"                              ,"Pesquisa + Processo + Sub-Processo + Obj. Control"," "," ","S"," "})
Aadd(aSIX,{"ICU","1","ICU_FILIAL+ICU_CODPQ+ICU_CODQT+ICU_PROCES+ICU_OBJCON+ICU_CODQST+ICU_MAT+ICU_FUNCAO","Pesquisa + Processo + Sub-Processo + Obj. Control + Questao + Pesquisa"," "," ","S"," "})
Aadd(aSIX,{"ICU","2","ICU_FILIAL+ICU_FUNCAO"                                                             ,"Funcao"," "," ","S"," "})
Aadd(aSIX,{"ICT","1","ICT_FILIAL+ICT_FUNCAO"                                                             ,"Funcao"," "," ","S"," "})
// Alteracoes
Aadd(aSIX,{"ICP","1","ICP_FILIAL+ICP_CODPQ+ICP_CODQT+ICP_PROCES+ICP_OBJCON+ICP_CODQST+ICP_MAT+ICP_RISCO" ,"Pesquisa + Processo + Sub-Processo + Obj. Control + Questao + Pesquisa"," "," ","S"," "})
Aadd(aSIX,{"ICD","1","ICD_FILIAL+ICD_RESPPQ+ICD_CODQT+ICD_PROCES+ICD_OBJCON+ICD_CODQST+ICD_CODALT"       ,"Resposta + Processo + Sub-Processo + Obj. Control + Questao + Codigo"," "," ","S"," "})

//Estrutura do SX3 a ser atualizada    
Aadd(aSX3,{"ICQ","01","ICQ_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial"                   ,"Sucursal"                 ,"Branch"                   ,"99"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," ","" ,"N"," "," "})
Aadd(aSX3,{"ICQ","02","ICQ_PONTO" ,"C",06,0,"Ponto"       ,"Punto"       ,"Point"       ,"Codigo do Ponto"          ,"Codigo del Punto"         ,"Point Code"               ,"999999"        ,""                                            ,"€€€€€€€€€€€€€€ ","IIF(INCLUI,GETSXENUM('ICQ','ICQ_PONTO'),'')"  ,""   ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," ",".F."," "," "," ","N"," "," "})
Aadd(aSX3,{"ICQ","04","ICQ_CODDES","C",06,0,"Cod.Objetivo","Cod.Objetivo","Cod.Objetivo","Codigo da Desc. Detalhada","Codigo  Desc. Detallada"  ,"Detail Description Code"  ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"€€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICQ","03","ICQ_DESC"  ,"C",45,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao do Ponto"       ,"Descripcion del Punto"    ,"Control Point Description","@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICQ","06","ICQ_MODULO","C",03,0,"Modulo"      ,"Modulo"      ,"Module"      ,"Codigo do Modulo"         ,"Codigo del Modulo"        ,"Module Code"              ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,"IA" ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICQ","05","ICQ_DESCDT","M",80,0,"Descr. Det." ,"Desc.Detal." ,"Detail Desc.","Descricao Detalhada"      ,"Descripcion Detallada"    ,"Detail Description"       ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ","IIF(!INCLUI,MSMM(ICQ->ICQ_CODDES,80),'')"     ,""   ,  1,"Ç€"," "," "," ","N"," ","V"," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","10","ICR_APLICA","C",01,0,"Aplicacao"   ,"Aplicacion"  ,"Apply"       ,"Ha alguma aplicacao ?"    ,"Ha alguma aplicacao ?"    ,"Ha alguma aplicacao ?"    ,"@!"            ,"Pertence('12')"                              ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," ","1=Se aplica;2=Nao se aplica"                                              ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","02","ICR_CODPQ" ,"C",06,0,"Pesquisa"    ,"Pesquisa"    ,"Search"      ,"Codigo da Pesquisa"       ,"Codigo da Pesquisa"       ,"Codigo da Pesquisa"       ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Ç€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","03","ICR_CODQT" ,"C",06,0,"Processo"    ,""            ,""            ,"Codigo do Processo"       ," "                        ," "                        ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÇÀ"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","04","ICR_PROCES","C",06,0,"Sub-Processo","Sub-Proceso" ,"Sub-Process" ,"Codigo do Sub-Processo"   ,"Codigo del Sub-Proceso"   ,"Sub-Process Code"         ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","07","ICR_MAT"   ,"C",10,0,"Usuario"     ,"Encuestado"  ,"Researched"  ,"Pesquisado"               ,"Encuestado"               ,"Researched"               ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","06","ICR_CODQST","C",06,0,"Cod. Questao","Cod. Preg."  ,"Ask Code"    ,"Codigo de Questao"        ,"Codigo de Pregunta"       ,"Ask Code"                 ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","08","ICR_PONTO" ,"C",06,0,"Ponto"       ,"Cod. Punto"  ,"Point Code"  ,"Codigo do Ponto"          ,"Codigo del Punto"         ,"Point Code"               ,""              ,"ICEAPTO()"                                   ,"€€€€€€€€€€€€€€ ",""                                             ,"ICQ",  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","01","ICR_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,""              ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","09","ICR_DESC"  ,"C",40,0,"Descricao"   ,"Descripcion" ,"Assertions"  ,"Descricao do Ponto"       ,"Descripcion del Punto"    ,"Control Point"            ,"@!"            ,"DESCPTO()"                                   ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","11","ICR_NOTA"  ,"C",01,0,"Quantificac.","Quantificac.","Quantificac.","Quantificacao da Aplicac.","Quantificacao da Aplicac.","Quantificacao da Aplicac.","@!"            ,"Pertence('012345')"                          ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," ","0=Nunca;1=Raramente;2=Uma vez ou outra;3=As vezes;4=Quase sempre;5=Sempre"," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"IC9","24","IC9_TEMTAB","C",01,0,"Tab. Relac." ,"Tab. Relac." ,"Relat. Table","Existe Tabela Relacionada","Hay Tabla Relacionada"    ,"There are table related"  ,"@!"            ,"Pertence('12')"                              ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Æ€"," "," "," ","N"," "," "," "," ","1=Sim;2=Nao"                                                              ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"IC9","25","IC9_TABELA","C",03,0,"Tabela"      ,"Tabla"       ,"Data Base"   ,"Nome da Tabela de Dados"  ,"Nombre de la Tabla Datos" ,"Data base Name"           ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,"I0" ,  1,"Æ€"," "," "," ","N"," "," "," "," ","1=Sim;2=Nao"                                                              ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"IC6","09","IC6_CODFUN","C",06,0,"Cod. Funcoes","Cod. Funcoes","Cod. Funcoes","Codigo Funcoes"           ,"Codigo Funcoes"           ,"Codigo Funcoes"           ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"IC6","10","IC6_FUNBAS","M",80,0,"Func.Basicas","Func.Basicas","Func.Basicas","Funcoes Basicas"          ,"Funcoes Basicas"          ,"Funcoes Basicas"          ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ","IIF(!INCLUI,MSMM(IC6->IC6_CODFUN),'')"        ,""   ,  1,"„€"," "," "," ","N"," ","V"," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"IC6","11","IC6_CODFOR","C",06,0,"Cod. Formul.","Cod. Formul.","Cod. Formul.","Codigo Formulario"        ,"Codigo Formulario"        ,"Codigo Formulario"        ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"IC6","12","IC6_FORMUL","M",80,0,"Formularios" ,"Informes"    ,"Reports"     ,"Formularios Criticos"     ,"Informes Criticos"        ,"Critical Reports"         ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ","IIF(!INCLUI,MSMM(IC6->IC6_CODFOR),'')"        ,""   ,  1,"„€"," "," "," ","N"," ","V"," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","01","ICO_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,""              ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","02","ICO_CODIGO","C",06,0,"Cod. Ocorre.","Cod. Ocorre.","Ocorr. Code" ,"Codigo da Ocorrencia"     ,"Codigo da Ocorrencia"     ,"Ocurrence Code"           ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Ç€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","06","ICO_MODULO","C",03,0,"Modulo"      ,"Modulo"      ,"Modulo"      ,"Sigla do Modulo"          ,"Sigla del Modulo"         ,"Module Typ"               ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÇÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","07","ICO_ORIGEM","C",06,0,"Origem"      ,"Origem"      ,"Origin"      ,"Origem das Informacoes"   ,"Origen de la informacion" ,"Information Origin"       ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","08","ICO_DESCRI","C",40,0,"Descricao"   ,"Decripcion"  ,"Descrption"  ,"Descricao da Ocorrencia"  ,"Descripcion de Ocorrencia","Description Ocurrence"    ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","09","ICO_USUARI","C",10,0,"Usuario"     ,"Usuario"     ,"User"        ,"Codigo do Usuario"        ,"Codigo del Usuario"       ,"User Code"                ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","03","ICO_RISCO" ,"C",06,0,"Codigo Risco","Cod. Riesgo" ,"Risk Code"   ,"Codigo do Risco"          ,"Codigo del Riesgo"        ,"Risk Code"                ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","04","ICO_DTOCOR","D",08,0,"Data Ocorr." ,"Fecha Ocorr.","Ocorr. Date" ,"Data da Ocorrencia"       ,"Fecha da Ocorrencia"      ,"Ocurrence Date"           ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Å€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","05","ICO_DATSIS","D",08,0,"Data Sistema","Fecha Sist." ,"System Date" ,"Data do Sistema"          ,"Fecha del Sistema"        ,"System Date"              ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Å€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","10","ICO_HORA"  ,"C",05,0,"Hora"        ,"Hora"        ,"Time"        ,"Hora da ocorrencia"       ,"Hora de la ocorrencia"    ,"Ocurrence time"           ,"9999"          ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","11","ICO_TIPO"  ,"C",01,0,"Tipo Ocorr." ,"Tipe Ocorr." ,"Ocurr. Type" ,"Tipo da Ocorrencia"       ,"Tipeo de la ocorrencia"   ,"Ocurrence Type"           ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","12","ICO_TIPORI","C",01,0,"Tipo Origem" ,"Tipo Origem" ,"Origin Type" ,"Tipo da Origem"           ,"Tipo de la Origen"        ,"Origin Type"              ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICO","13","ICO_STATUS","C",01,0,"Status"      ,"Estatus"     ,"Status"      ,"Status da Ocorrencia"     ,"Estatus de la Ocorrencia" ,"Ocurrence Status"         ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICQ","07","ICQ_TOPICO","C",06,0,"Topico"      ,"Topico"      ,"Topico"      ,"Subdivisao de Assuntos"   ,"Subdivisao de Assuntos"   ,"Sharing Point of Envirom.","@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,"IB" ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICD","11","ICD_OBJCON","C",06,0,"Obj. Control","Obj. Control","Obj. Control","Objetivo de Controle"     ,"Objetivo de Controle"     ,"Objetivo de Controle"     ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"†À"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","01","ICS_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,""              ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","02","ICS_CODPQ" ,"C",06,0,"Pesquisa"    ,"Pesquisa"    ,"Search"      ,"Codigo da Pesquisa"       ,"Codigo da Pesquisa"       ,"Codigo da Pesquisa"       ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Ç€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","03","ICS_CODQT" ,"C",06,0,"Processo"    ,"Processo"    ,"Processo"    ,"Codigo do Processo"       ,"Codigo del Cuestionario"  ,"Questionary Code"         ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÇÀ"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","04","ICS_PROCES","C",06,0,"Sub-Processo","Sub-Processo","Sub-Processo","Codigo do Sub-Processo"   ,"Codigo del Proceso"       ,"Process Code"             ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","05","ICS_OBJCON","C",06,0,"Obj. Control","Obj.Control" ,"Ctrl Objetiv","Codigo do Obj. Controle"  ,"Codigo do Obj. Controle"  ,"Codigo do Obj. Controle"  ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","06","ICS_CODDES","C",06,0,"Cod. Desc"   ,"Cod. Desc"   ,"Cod. Desc"   ,"Codigo Descricao"         ,"Codigo Descricao"         ,"Codigo Descricao"         ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICS","07","ICS_DESCRI","M",80,0,"Descricao"   ,"Descricao"   ,"Descricao"   ,"Desc Objetivo de Controle","Desc Objetivo de Controle","Desc Objetivo de Controle","@!"            ,""                                            ,"€€€€€€€€€€€€€€ ","IIF(!INCLUI,MSMM(ICS->ICS_CODDES,80),'')"     ,""   ,  1,"ÆÀ"," "," "," ","S"," ","V"," "," ","1=Se aplica;2=Nao se aplica"                                              ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICR","05","ICR_OBJCON","C",06,0,"Obj. Control","Obj.Control" ,"Ctrl Objetiv","Codigo do Ponto"          ,"Codigo del Punto"         ,"Point Code"               ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICT","01","ICT_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial"                   ,"Sucursal"                 ,"Branch"                   ,"99"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICT","02","ICT_FUNCAO","C",10,0,"Funcao"      ,"Funcion"     ,"Funtion"     ,"Codigo da Funcao"         ,"Codigo de la Funcion"     ,"Function Code"            ,"@!"            ,"ICEA045FUN()"                                ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICT","03","ICT_DESCRI","C",50,0,"Descricao"   ,"Descripcion" ,"Description" ,"Descricao do Ponto"       ,"Descripcion del Punto"    ,"Control Point Description","@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICT","04","ICT_MODULO","C",03,0,"Modulo"      ,"Modulo"      ,"Module"      ,"Codigo do Modulo"         ,"Codigo del Modulo"        ,"Module Code"              ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,"IA" ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICT","05","ICT_TOPICO","C",06,0,"Topico"      ,"Topico"      ,"Topico"      ,"Subdivisao de Assuntos"   ,"Subdivisao de Assuntos"   ,"Sharing Point of Envirom.","@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,"IB" ,  1,"„€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","01","ICU_FILIAL","C",02,0,"Filial"      ,"Sucursal"    ,"Branch"      ,"Filial do Sistema"        ,"Sucursal del Sistema"     ,"System Branch"            ,""              ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"„€"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","02","ICU_CODPQ" ,"C",06,0,"Pesquisa"    ,"Pesquisa"    ,"Search"      ,"Codigo da Resposta"       ,"Codigo de la Respuesta"   ,"Answer Code"              ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"Ç€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","03","ICU_CODQT" ,"C",06,0,"Processo"    ,"Processo"    ,"Processo"    ,"Codigo do Questionario"   ,"Codigo del Cuestionario"  ,"Questionary Code"         ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÇÀ"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","04","ICU_PROCES","C",06,0,"Sub-Processo","Sub-Processo","Sub-Processo","Codigo do Sub-Processo"   ,"Codigo do Sub-Processo"   ,"Codigo do Sub-Processo"   ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","05","ICU_OBJCON","C",06,0,"Obj. Control","Obj.Control" ,"Ctrl Objetiv","Codigo do Ponto"          ,"Codigo del Punto"         ,"Point Code"               ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","06","ICU_CODQST","C",06,0,"Cod. Questao","Cod. Preg."  ,"Ask Code"    ,"Codigo de Questao"        ,"Codigo de Pregunta"       ,"Ask Code"                 ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","07","ICU_MAT"   ,"C",10,0,"Usuario"     ,"Encuestado"  ,"Researched"  ,"Pesquisado"               ,"Encuestado"               ,"Researched"               ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","08","ICU_FUNCAO","C",10,0,"Funcao"      ,"Funcion"     ,"Function"    ,"Codigo da Funcao"         ,"Codigo de la Funcion"     ,"Function Code"            ,""              ,"ICEAEVI()"                                   ,"€€€€€€€€€€€€€€ ",""                                             ,"ICT",  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICU","09","ICU_DESCRI","C",50,0,"Descricao"   ,"Descripcion" ,"Assertions"  ,"Descricao do Ponto"       ,"Descripcion de la Funcion","Descrption Function Code" ,"@!"            ,"DESCEVI()"                                   ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICA","12","ICA_CANCQT","C",01,0,"Cancela Ques","Cancel Cuest","Cancel Quest","Cancela Questionario"     ,"Cancela Cuestionario"     ,"Skip to Question"         ,"@!"            ,"Pertence('12')"                              ,"€€€€€€€€€€€€€€ ","IIF(INCLUI,'2','')"                           ,""   ,  1,"†€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," ","'@!'"," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICD","12","ICD_CODACA","C",10,0,"Plano Acao"  ,"Plan Accion" ,"Action Plan" ,"Codigo do Plano de Acao"  ,"Codigo del Plan Accion"   ,"Action Plan Code"         ,"@R 999999/9999",""                                            ,"€€€€€€€€€€€€€€€",""                                             ,"QI3",  1,"†À"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICD","13","ICD_REVACA","C",02,0,"Revisao"     ,"Revision"    ,"Revision"    ,"Codigo Revisao Acao"      ,"Codigo Revision Accion"   ,"Action Revision Code"     ,"@!"            ,""                                            ,"€€€€€€€€€˜€€€€€","'00'"                                         ,""   ,  1,"Ã€"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," ",".F."," "," "," ","S"," "," "})
Aadd(aSX3,{"ICH","06","ICH_OBJCON","C",06,0,"Obj. Control","Obj. Control","Obj. Control","Objetivo de Controle"     ,"Objetivo de Controle"     ,"Objetivo de Controle"     ,"@!"            ,""                                            ,"€€€€€€€€€€€€€€€",""                                             ,""   ,  1,"†À"," "," "," ","S"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})
Aadd(aSX3,{"ICP","05","ICP_OBJCON","C",06,0,"Obj. Control","Obj.Control" ,"Obj. Control","Objetivo de Controle"     ,"Objetivo de Controle"     ,"Objetivo de Controle"     ,""              ,""                                            ,"€€€€€€€€€€€€€€ ",""                                             ,""   ,  1,"ÆÀ"," "," "," ","N"," "," "," "," "," "                                                                        ," "," "," "," "," "," "," ","N"," "," "})

//Estrutura do SXB a ser atualizada
Aadd(aSXB,{"ICQ","1","01","DB","Pontos de Controle"  ,"Puntos de Control"   ,"Control Point"       ,"ICQ"                                                                   	 })
Aadd(aSXB,{"ICQ","2","01","01","Codigo do Ponto"     ,"Codigo del Punto"    ,"Point Code"          ," "                                                                   	     })
Aadd(aSXB,{"ICQ","3","01","01","Cadastra Novo"       ,"Registra Nuevo"      ,"Add New"             ,"01"                                                                   	 })
Aadd(aSXB,{"ICQ","4","03","01","Codigo do Ponto"     ,"Codigo del Punto"    ,"Point Code"          ,"ICQ_PONTO"                                                                 })
Aadd(aSXB,{"ICQ","4","03","02","Modulo"              ,"Modelo"              ,"Environment"         ,"ICQ_MODULO"                                                                })
Aadd(aSXB,{"ICQ","4","03","03","Descricao"           ,"Descripcion"         ,"Description"         ,"ICQ_DESC"                                                                  })
Aadd(aSXB,{"ICQ","5","01","  ","                    ","                    ","                    ","ICQ->ICQ_PONTO"                                                            })
Aadd(aSXB,{"ICT","1","01","DB","Evidencias"          ,"Evidencias"          ,"Evidencias"          ,"ICT"                                                                   	 })
Aadd(aSXB,{"ICT","2","01","01","Funcao de Evidencia" ,"Funcao de Evidencia" ,"Funcao de Evidencia" ," "                                                                     	 })
Aadd(aSXB,{"ICT","4","01","01","Funcao"              ,"Funcion"             ,"Funtion"             ,"ICT_FUNCAO"                                            	                 })
Aadd(aSXB,{"ICT","4","01","02","Descricao"           ,"Descripcion"         ,"Description"         ,"ICT_DESCRI"                                                      	         })
Aadd(aSXB,{"ICT","5","01","  ","                    ","                    ","                    ","ICT->ICT_FUNCAO"                                                      	 })


//Varre todas as empresas
dbSelectArea("SM0")
ProcRegua(LastRec())
dbGoTop()
While !Eof()   
	//Realiza a atualizacao do dicionario e base de dados
	If cLastEmp <> SM0->M0_CODIGO
		MsgRun("Aguarde!!! Atualizando dicionario de dados da empresa : "+SM0->M0_CODIGO,,{||CursorWait(),UpDateSXS(aSX2,aSIX,aSX3,aSXB,aSX7,.F.),CursorArrow()})
		cLastEmp := SM0->M0_CODIGO
	EndIf	
	dbSelectArea("SM0")
	dbSkip()
EndDo

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AtuSX5	³ Autor ³Paulo Emidio de Barros ³ Data ³04/09/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Compatibiliza as Tabelas utilizadas no SIGAICE			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AtuSX5()													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEAtuxSX5()
Local aRegSX5 := {}
Local nReg    := 0

Aadd(aRegSX5,{"IA","ATF","ATIVO FIXO","ATIVO FIXO","COMPRAS"})
Aadd(aRegSX5,{"IA","COM","COMPRAS","COMPRAS","COMPRAS"})
Aadd(aRegSX5,{"IA","CTB","CONTABILIDADE GERENCIAL","CONTABILIDADE GERENCIAL","COMPRAS"})
Aadd(aRegSX5,{"IA","EST","ESTOQUE CUSTOS","ESTOQUE CUSTOS","COMPRAS"})
Aadd(aRegSX5,{"IA","FAT","FATURAMENTO","FATURAMENTO","COMPRAS"})
Aadd(aRegSX5,{"IA","FIN","FINANCEIRO","FINANCEIRO","COMPRAS"})
Aadd(aRegSX5,{"IA","GPE","GESTAO E ADMINISTRACO DE PESSOAL","GESTION Y ADMINSTRACION DE PERNONAL","COMPRAS"})
Aadd(aRegSX5,{"IA","ICE","CONTROLES INTERNOS","CONTROLES INTERNOS","INTERNAL CONTROLS"})
Aadd(aRegSX5,{"IA","PCP","PLANEJAMENTO DE CONTROLE DE PRODUCAO","PLANEJAMENTO DE CONTROLE DE PRODUCAO","COMPRAS"})
Aadd(aRegSX5,{"IA","QAD","CONTROLE DE AAUDITORIAS","CONTROLE NAO CONFORMIDADES","COMPRAS"})
Aadd(aRegSX5,{"IA","QNC","CONTROLE NAO CONFORMIDADES","CONTROLE NAO CONFORMIDADES","COMPRAS"})
Aadd(aRegSX5,{"IB","01","NOSSA MISSAO","NUESTRA MISSION","MISSION US"})
Aadd(aRegSX5,{"IB","02","POLITICA DE CONTROLES INTERNOS","POLITICA DE CONTROLES INTERNOS","INTERNAL CONTROL POLITIC"})
Aadd(aRegSX5,{"IB","03","ASPECTOS GERAIS DE CONTROLE","APSECTOS GENERALES DE CONTROL","GENERAL CONTROL ASPECT"})
Aadd(aRegSX5,{"IB","04","ADMINSTRACAO DE PESSOAL","ADMINISTRACION DE PERSONAL","PEOPLE ADMINISTRATION"})
Aadd(aRegSX5,{"IB","05","ADMINISTRACAO DE ATIVOS","ADMINISTRACION DE ACTIVOS","ATIVES ADMINISTRATION"})
Aadd(aRegSX5,{"IB","06","CAIXA E BANCOS","CAJA Y BANCOS","BANK AND CASH"})
Aadd(aRegSX5,{"IB","07","COMPRAS","COMPRAS","BUY"})
Aadd(aRegSX5,{"IB","08","COMPRAS DIRETAS","COMPRAS DIRECTAS","DIRECT BUY"})
Aadd(aRegSX5,{"IB","09","COMPRAS INDIRETAS E SERVICOS","COMPRAS INDIRECTAS E SERVICIOS","UNDIRECT BUY AND SERVICES"})
Aadd(aRegSX5,{"IB","10","IMPORTACOES","IMPORTACIONES","IMPORTATION"})
Aadd(aRegSX5,{"IB","11","CONTABILIDADE","CONTABILIDAD","ACCOUNT"})
Aadd(aRegSX5,{"IB","12","CONTROLE ORCAMENTARIO","CONTROL DE PRESUPUESTOS","ACCOUNT"})
Aadd(aRegSX5,{"IB","13","CREDITO E COBRANCA","CREDITO E COBRANCA","CREDIT AND"})
Aadd(aRegSX5,{"IB","14","CUSTOS","COSTOS","CUST"})
Aadd(aRegSX5,{"IB","15","DESPESAS DE VIAGENS","GASTOS DE VIAGENS","CUST OF TRIP"})
Aadd(aRegSX5,{"IB","16","CODIGO DE ETICA","CODIGO DE ETICA","ETIC CODE"})
Aadd(aRegSX5,{"IB","17","EXPEDICAO","EXPEDICION","EXPEDITION"})
Aadd(aRegSX5,{"IB","18","FATURAMENTO","FACTURACION","INVOICES"})
Aadd(aRegSX5,{"IB","19","FOLHA DE PAGAMENTO","HOJA DE PAGOS","PAYMENT SHEET"})
Aadd(aRegSX5,{"IB","20","FUNDO DE CAIXA","FONDOS DE CAJA","CASH FOUNDATION"})
Aadd(aRegSX5,{"IB","21","CONFLITOS DE INTERSSES","CONFLTOS","FIGHT AND ..."})
Aadd(aRegSX5,{"IB","22","INVENTARIOS E ESTOQUES","INVETARIOS Y STOCKS","INVENTARY AND STOCKS"})
Aadd(aRegSX5,{"IB","23","PAGAMENTOS","PAGOS","PAYMENTS"})
Aadd(aRegSX5,{"IB","24","MARKETING","MARKET","MARKETING"})
Aadd(aRegSX5,{"IB","25","PROCESSOS DE APROVACAO","PROCESOS DE APROBACION","APROVE PROCESS"})
Aadd(aRegSX5,{"IB","26","QUALIDADE TOTAL","CALIDAD TOTAL","TOTAL QUALITY"})
Aadd(aRegSX5,{"IB","27","RECEBIMENTOS DE CAIXA","COBROS DE CAJA","CASH RECIEVING"})
Aadd(aRegSX5,{"IB","28","RECEBIMENTOS DE MERCADORIAS","RECEBIMIENTOS DE MERCADORIAS","PRODUCT RECIEVING"})
Aadd(aRegSX5,{"IB","29","RECONCILIACAO BANCARIA","RECONCILIACION BANCARIA","BANK ASSERTATION"})
Aadd(aRegSX5,{"IB","30","SEGURANCA","SEGURIDAD","SECURITY"})
Aadd(aRegSX5,{"IB","31","SEGUROS","SEGUROS","SEGUROS"})
Aadd(aRegSX5,{"IB","32","SERVICOS ADMINISTRATIVOS","SERVICIOS ADMINISTRACTIVOS","ADMINISTRATIVE SERVICES"})
Aadd(aRegSX5,{"IB","33","SISTEMAS","SISTEMAS","SYSTEMS"})
Aadd(aRegSX5,{"IB","34","SUCATAS, MATERIAIS OBSOLETOS","SUCATAS, MATERIALES OBSOLETOS","RECICLE, OBSOLET ITEMS"})
Aadd(aRegSX5,{"IB","35","VENDAS","VENTAS","SALES"})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as tabelas no SX5, que sao utilizadas na ICE        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSetOrder(1)
For nReg := 1 To Len(aRegSX5)
	If dbSeek(xFilial("SX5")+aRegSX5[nReg,1]+aRegSX5[nReg,2])
		RecLock("SX5",.F.)
	Else
		RecLock("SX5",.T.)
	EndIf               
	SX5->X5_FILIAL  := xFilial("SX5") 
	SX5->X5_TABELA  := aRegSX5[nReg,1]
	SX5->X5_CHAVE   := aRegSX5[nReg,2]
	SX5->X5_DESCRI  := aRegSX5[nReg,3]
	SX5->X5_DESCSPA := aRegSX5[nReg,4]
	SX5->X5_DESCENG := aRegSX5[nReg,5]
	MsUnLock()                  
Next nReg
                    
Return(NIL)
