#include "Rwmake.ch"
#include "KEXA700.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXA700  ³ Autor ³ Almeida          	    ³ Data ³ 03.04.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina appendar arquivos padroes                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Marcelo L. Hruschka - 02/08/01                              ³±±
±±³          ³ Incluido a Inclusao/Validacao dos parametros: MV_ULMES e    ³±±
±±³          ³ MV_DOCSEQ, que devem ser por filial.                        ³±±
±±³Alteracao ³ Ronaldo - 17/10/01                                          ³±±
±±³          ³ Alterado para verificar a quantidade de registros na empresa³±±
±±³          ³ Teste nos arquivos SB1,SA1,SD2,SL2 e SC6.				   ³±±
±±³Alteracao ³ Priscila - 20/08/04                                         ³±±
±±³          ³ Alterado para incluir os dados do arquivo PE9 (Subcategorias³±±
±±³Alteracao ³ Priscila - 23/11/04                                         ³±±
±±³          ³ Alterado para criar base padrao para Nicaragua.             ³±±
±±³Alteracao ³ Danilo Calil - 14/07/06                                     ³±±
±±³          ³ Altera a descricao do campo L2_KTROCA onde houve "Kodak".   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa700()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declara Variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _aAreaSM0  := SM0->(GetArea())
Local _aAreaSX5  := SX5->(GetArea())
Local _cDocSeq   := "000000"
Local _cUlMes    := "20010131"
Local _cEmpresa  := SM0->M0_CODIGO
Private cGetArea := GetArea()
Private cAliasK  := "SIGAKOD" // Alias 

//Validar numero de registros da Empresa Teste
If SM0->M0_CODIGO == "99" .AND. SM0->M0_CODFIL == "01" .AND. ;
	Alltrim(SM0->M0_FILIAL) == "MATRIZ" .AND. Alltrim(SM0->M0_NOME) == "TESTE"
	
	If !KValReg()
		MsgAlert(OemToAnsi(STR0084),OemToAnsi(STR0085)) //"Ultrapassado numero de registros permitidos para a Empresa Teste","Atencao!"
		DisarmTransaction()
		Quit
	Endif
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Appenda parametros MV_ULMES e MV_DOCSEQ, se exitir a necessidade      ³
//³ e apaga os respectivos, quando exitir registro com a filial em branco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SX6")
If MsSeek("  "+"MV_DOCSEQ")   
	_cDocSeq := SX6->X6_CONTEUD
    RecLock("SX6",.F.)
    DbDelete()
    MsUnLock()
Endif

If MsSeek("  "+"MV_ULMES")   
	_cUlMes := SX6->X6_CONTEUD
	RecLock("SX6",.F.)
	DbDelete()
	MsUnLock()
Endif
   
DbSelectArea("SM0")
DbGoTop()
While !SM0->(Eof())  // Somente da empresa corrente
	If SM0->M0_CODIGO <> _cEmpresa
		SM0->(DbSkip())
		Loop
	Endif   
    DbSelectArea("SX6")
    If !MsSeek(SM0->M0_CODFIL + "MV_DOCSEQ")
		RecLock("SX6",.T.)
		Replace X6_FIL     with SM0->M0_CODFIL
		Replace X6_VAR     with "MV_DOCSEQ"
		Replace X6_TIPO    with "C"
		Replace X6_DESCRIC with OemToAnsi(STR0081)
		Replace X6_DSCSPA  with OemToAnsi(STR0081)
		Replace X6_DSCENG  with OemToAnsi(STR0081)         
		Replace X6_DESC1   with OemToAnsi(STR0082)
		Replace X6_DSCSPA1 with OemToAnsi(STR0082)
		Replace X6_DSCENG1 with OemToAnsi(STR0082)         
		Replace X6_DESC2   with OemToAnsi(STR0083)
		Replace X6_DSCSPA2 with OemToAnsi(STR0083)
		Replace X6_DSCENG2 with OemToAnsi(STR0083)
		Replace X6_CONTEUD with _cDocSeq
		Replace X6_CONTSPA with _cDocSeq
		Replace X6_CONTENG with _cDocSeq

		MsUnlock()
		DbCommit()
    Endif

    If !MsSeek(SM0->M0_CODFIL + "MV_ULMES")
		RecLock("SX6",.T.)
		Replace X6_FIL     with SM0->M0_CODFIL
		Replace X6_VAR     with "MV_ULMES"
		Replace X6_TIPO    with "D"
		Replace X6_DESCRIC with OemToAnsi(STR0080)
		Replace X6_DSCSPA  with OemToAnsi(STR0080)
		Replace X6_DSCENG  with OemToAnsi(STR0080)         
		Replace X6_CONTEUD with _cUlMes
		Replace X6_CONTSPA with _cUlMes 
		Replace X6_CONTENG with _cUlMes 
        MsUnlock()
        DbCommit()
	Endif

	SM0->(DbSkip())
End
   
RestArea(_aAreaSM0)
RestArea(_aAreaSX5)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajuste no SXB para que o Pergunte CLI retorne apenas o ³                                    
//³ codigo do cliente, obedecendo ao padrao do Siga.       ³                                    
//³ Nesta rotina sera removido o retorno "LOJA".		   ³                                    
//³ XB_ALIAS  	XB_TIPO 	XB_SEQ				 		   ³                                    
//³ CLI			5	 		02							   ³                                    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                    

dbSelectArea("SXB")
dbSetOrder(1)
if MsSeek("CLI502") // XB_ALIAS + XB_TIPO + XB_SEQ
	RecLock("SXB",.F.)
	dbDelete() 
	MsUnlock()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a busca no X3 para mudar a descricao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SX3" )
DbSetOrder( 2 )
If MsSeek( "L2_KTROCA" )
	If AllTrim( SX3->X3_DESCRIC ) == STR0106
		RecLock( "SX3", .F. )
		Replace SX3->X3_DESCRIC With STR0107
		MsUnlock()
	EndIf
	If AllTrim( SX3->X3_DESCSPA ) == STR0106
		RecLock( "SX3", .F. )
		Replace SX3->X3_DESCSPA With STR0107
		MsUnlock()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a abertura do arquivo sigamat.kod  alias Kodak que se encontra no     ³                                    ³
//³Sigaadv junto com seu indice SigaKoda.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !OpenArq(@cAliasK) // Responsavel pela abertura do cAliasK
   return(.f.)
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o Diretorio onde seram baixados os arquivos Padroes                   ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		#define STR0078 "Verificando Arquivos Padroes.... "
//		#define STR0079 "Aguarde"
Processa({||GeraArq(@cAliasK)},STR0078,STR0079)
  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa rotina de Importacao de Arquivos Automatica    ³                                    
//³ para isto o parametro MV_IMPFILE deve ser igual .T.    ³                                    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//NAO SERA MAIS USADO O CONCEITO DO PARAMETRO MV_IMPFILE
//PORQUE DEVERA USAR O CONCEITO DE JOB
//KEXA221()

Return()



Static Function GeraArq()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declara Variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAlias	  := Alias()
Local cDiretorio := ""
Local aArquivos  := {}
Local nX         := 0
Local aHeaderDes := {}
Local aHeaderOri := {}
Local cnt        := 0
Local cCampo     := ""
Local cArquivo   := ""
Local lPC1       := .F.
Local lPD3       := .F.
Local lGrava     := .F.
Local aStru      := {}
Local cIndice    := ""  // Indice utilizado no Padrao
Local nTAppend   := 0
Local lFAppend   := .F.
Local cConteudo  := ""   
Local nY         := 0

Private lTravaX2 := .F.
Private nTaxa    := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o Diretorio onde seram baixados os arquivos Padroes                   ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisloc == "BRA"
	cDiretorio := "\PADRAO\BRASIL\"
ElseIF cPaisloc == "CHI"
	cDiretorio := "\PADRAO\CHILE\"
ElseIF cPaisloc == "MEX"
	cDiretorio := "\PADRAO\MEXICO\"
ElseIF  cPaisloc == "ARG"
	cDiretorio := "\PADRAO\ARGENTINA\"
ElseIF  cPaisloc == "EUA"
	cDiretorio := "\PADRAO\EUA\"
ElseIF  cPaisloc == "COL"
	cDiretorio := "\PADRAO\COLOMBIA\"
ElseIF  cPaisloc == "PAR"
	cDiretorio := "\PADRAO\PARAGUAY\"
ElseIF  cPaisloc == "URU"
	cDiretorio := "\PADRAO\URUGUAY\"
ElseIF  cPaisloc == "POR"
	cDiretorio := 	"\PADRAO\PORTORICO\"
ElseIF  cPaisloc == "VEN"
	cDiretorio := 	"\PADRAO\VENEZUELA\"
ElseIF  cPaisloc == "PER"
	cDiretorio := 	"\PADRAO\PERU\"
ElseIF  cPaisloc == "PAN"
	cDiretorio := 	"\PADRAO\PANAMA\"
ElseIF  cPaisloc == "EQU"
	cDiretorio := 	"\PADRAO\EQUADOR\"
ElseIF   cPaisloc == "REP"
	cDiretorio :=  "\PADRAO\REPUBLICA\"
ElseIF   cPaisloc == "SAL"
	cDiretorio :=  "\PADRAO\ELSALVADOR\"
ElseIF   cPaisloc == "GUA"
	cDiretorio :=  "\PADRAO\GUATEMALA\"
ElseIF   cPaisloc == "NIC"
	cDiretorio :=  "\PADRAO\NICARAGUA\"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivos Padroes do Sistema - Sao appendados independente de Qualquer Coisa. ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aArquivos,{"PC1",.F.})       // Cabecalho de Boletos
AADD(aArquivos,{"PC2",.F.})       // Itens dos Boletos
AADD(aArquivos,{"PC6",.F.})       // Cadastro de Status de Envelopes
AADD(aArquivos,{"PC7",.F.})       // Cadastro de Especies
AADD(aArquivos,{"PC8",.F.})       // Cabecalho Impressao de Envelopes
AADD(aArquivos,{"PC9",.F.})       // Itens da Impressao de Envelopes
AADD(aArquivos,{"PD8",.F.})       // Configuracao de arquivos para exportacao/importacao

IF  cPaisloc == "BRA"
	AADD(aArquivos,{"PE9",.F.})       // Cadastro de SubCategorias
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arquivos Padroes do Sistema - Sao appendados Dependendo do Pais.             ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Estao totalmente Vazios
AADD(aArquivos,{"SAE",.F.})
AADD(aArquivos,{"SB1",.F.})
AADD(aArquivos,{"SB0",.F.})
AADD(aArquivos,{"SB5",.F.})
AADD(aArquivos,{"SG1",.F.})
AADD(aArquivos,{"PB7",.F.})
AADD(aArquivos,{"PD2",.F.})
AADD(aArquivos,{"PD3",.F.})
AADD(aArquivos,{"PD5",.F.})
AADD(aArquivos,{"PD6",.F.})
AADD(aArquivos,{"PB5",.F.})

// Possuem Informacoes que devem ser Eliminadas antes de appendar
// para evitar seek a todo momento da Abertura  verifico de PD3 e PC1 estao
// vazios para iniciar o processo para estes arquivos.
// O Segundo parametro indica que para ser AppEnd Depende do Resultado de
// lPD3 e lPC1

AADD(aArquivos,{"SA1",.T.})
AADD(aArquivos,{"SA2",.T.})
AADD(aArquivos,{"SE4",.T.})
AADD(aArquivos,{"SED",.T.})
AADD(aArquivos,{"SF4",.T.})
AADD(aArquivos,{"SF5",.T.})
AADD(aArquivos,{"SBM",.T.})
AADD(aArquivos,{"SFB",.T.})       // Somente utilizado no chile
AADD(aArquivos,{"SFC",.T.})       // somente utilizado no chile


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio o processo para validar se sera appendado e qual a maneira mais      ³
//³ eficiente e rapida para executar este servico.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea(cAliasK)
DbGoTop()
If EOF()
	lFAppend:=.T.
Else
	If !MsSeek(SM0->M0_CODIGO)   				// caso nao tenha encontrado a empresa appenda tudo
		lFAppend:=.T.
	ElseIf !MsSeek(SM0->M0_CODIGO+SM0->M0_CODFIL)  // Busca Filial e Codigo dentro do Kodak
		lFAppend:=.F.
	Else
		aArquivos := {}
		//Verifica se existem informacoes no PD8 porque e necessario apendar na atualizacao
		If !BuscaPD8()
			AADD(aArquivos,{"PD8",.F.})
			lFAppend:= .F.
		EndIf	
		If cPaisloc == "BRA" .AND. !BuscaPE9()
			AADD(aArquivos,{"PE9",.F.})
			lFAppend:= .F.
		EndIf
		If Len(aArquivos) <= 0	//Se nao tiver arquivos para importar
		    Kx700AtuSF4()
			FechaArq(@cAliasK)                         // Nao ha necessidade de efetuar Append
			Return(.t.)
		EndIf	
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se o Arquivo esta Vazio. Se estiver e for a primeira vez que o     ³
//³ sistema esta sendo usado utilizo lFAppend = .T. em qualquer outro caso      ³
//³ utilizamos lFAppend = .F. logo e efetuado um Seek por motivo de seguranca   ³
//³ mantendo a integridade da base.                                             ³
//³ O motivo de existencia do nosso arquivo SIGAMAT.KOD e agilizar o processo   ³
//³ nas proximas entradas evitando que o sistema venha vazer um seek em todas   ³
//³ as bases antes de entrar.                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ProcRegua(Len(aArquivos))


If lFAppend
	
	For nX := 1 to Len(aArquivos)
		
		IncProc()
		
		cArquivo:=(cDiretorio+aArquivos[nX][1]+".dbf")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar:                                                                           ³
		//³1)  Se  o arquivo esta aberto;                                                       ³
		//³2)  Se  X2 esta travado pois nao posso ter outros usuarios executando a mesma rotina;³
		//³3)  Se o Arquivo que sera apendado existe.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(aArquivos[nX][1])
		If Select(aArquivos[nX][1]) > 0 .AND. File(cArquivo)
			
			dbSelectArea(aArquivos[nX][1])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Forca um dbGoTop() pq em base Oracle, intermitentemente, a base, mesmo vazia nao   ³
			//³indicava isto e o retorno do LastRec() nem sempre estava zerado.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbGoTop()
			
			lGrava:=.F.
			
			If aArquivos[nX][2]  .AND.;     // Se .f. Indica que e um arquivo com informacoes
				lPD3 .AND. lPC1               // Portando para ser appendado o SB1 e PC6 deveria
				Dbgotop()                     // Istar Vazio para que o mesmo seja deletado todos
				While !Eof()                 // os registros antes de prosseguir.
					RecLock(aArquivos[nX][1],.F.)
					dbDelete()
					MsUnLock()
					dbSKIP()
				End
				lGrava:=.T.
			Endif
			
			If LastRec() == 0 .OR. lGrava    // Esta Vazio
				
				IIF(aArquivos[nX][1]=="PD3",lPD3:=.T.,)
				IIF(aArquivos[nX][1]=="PC1",lPC1:=.T.,)
				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Retirada a trava do SX2 porque estava bloqueando o acesso por outra estacao quando ³
				//³executada alguma rotina em JOB.                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//If TravaX2()                    // Consegui travar SX2
					
					// Arquivo Destino
					DbSelectArea(aArquivos[nX][1])
					aHeaderDes := {}
					For cnt:= 1 to fcount()
						cCampo:= Fieldname(cnt)
						AADD(aHeaderDes,cCampo)
					Next cnt
					
					// Arquivo Origem
					dbusearea(.T.,,cArquivo,"TRB",.F.,.F.)        // Abre em modo Exclusivo
					DbSelectArea("TRB")
					DbGotop()
					aHeaderOri := {}
					For cnt:= 1 to fcount()
						cCampo:= Fieldname(cnt)
						AADD(aHeaderOri,cCampo)
					Next cnt
					
					// Total de Arquivos Appendados
					nTAppend ++
					
					//
					// Executa o Append do Arquivo.
					//
					
					// Verifico se esta vazio antes de Appendar
					While TRB->(!Eof())     // Origem
						
						
						DbSelectArea(aArquivos[nX][1]) // Destino
						
						// Grava Campo a Campo
						Reclock(aArquivos[nX][1],.T.)
						For cnt:= 1 to len(aHeaderDes)
							If "_FILIAL"$aHeaderDes[cnt]
								Field->&(aHeaderDes[cnt]):= xFilial(aArquivos[nX][1])
							ElseIf "PD8_FILEXP" $ aHeaderDes[cnt]
								Field->&(aHeaderDes[cnt]):= SM0->M0_CODFIL
							Else
								// Verifico se existe o Campo na base que sera appendada
								if Ascan(aHeaderOri,aHeaderDes[cnt]) # 0
									Field->&(aHeaderDes[cnt]):= TRB->&(aHeaderDes[cnt])
								Endif
							Endif
						Next cnt
						Msunlock()
						
						DbSelectArea("TRB")
						TRB->(DBSKIP())
					End
					TRB->(DbCloseArea())
					aArquivos[nX][2]:=.T.
				//EndIf
			Endif
		EndIf
	Next nX
	
	
	
Else  // Utilizado na Criacao de Filiais.
	
	
	
	For nX := 1 to Len(aArquivos)
		
		IncProc()
		
		cArquivo:=(cDiretorio+aArquivos[nX][1]+".dbf")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar:                                                                           ³
		//³1)  Se  o arquivo esta aberto;                                                       ³
		//³2)  Se  X2 esta travado pois nao posso ter outros usuarios executando a mesma rotina;³
		//³3)  Se o Arquivo que sera apendado existe.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If Select(aArquivos[nX][1]) > 0 .AND. File(cArquivo)
			
			DbSelectArea(aArquivos[nX][1])
			
			If Alltrim(xFilial(aArquivos[nX][1])) == ""   // Compartilhado nao Appenda novamente
				lGrava:=.f.
			Else
				lGrava:=.T.
			Endif
			
			
			If LastRec() == 0 .OR. lGrava    // Esta Vazio
				
				IIF(aArquivos[nX][1]=="PD3",lPD3:=.T.,)
				IIF(aArquivos[nX][1]=="PC1",lPC1:=.T.,)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Retirada a trava do SX2 porque estava bloqueando o acesso por outra estacao quando ³
				//³executada alguma rotina em JOB.                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//If TravaX2()                    // Consegui travar SX2
					
					//
					// Prepara extruturas para Executar Append
					//
					
					
					// Arquivo Destino
					DbSelectArea(aArquivos[nX][1])
					aHeaderDes := {}
					For cnt:= 1 to fcount()
						cCampo:= Fieldname(cnt)
						AADD(aHeaderDes,cCampo)
					Next cnt
					
					// Arquivo Origem
					dbusearea(.T.,,cArquivo,"TRB",.F.,.F.)        // Abre em modo Exclusivo
					DbSelectArea("TRB")
					DbGotop()
					aHeaderOri := {}
					For cnt:= 1 to fcount()
						cCampo:= Fieldname(cnt)
						AADD(aHeaderOri,cCampo)
					Next cnt
					
					
					// Apanho o Indice chave utilizado pelo arquivo
					// Destino.
					// Retiro desta chave a Filial para acrescentar a filial corrente
					DbSelectArea(aArquivos[nX][1]) // Destino
					DbsetOrder(1)
					cIndice := IndexKey(1)
					For nY:= 1 TO LEN(cIndice)
						If substr(cIndice,nY,1) = "+"
							cIndice := substr(cIndice,nY+1,100)
							Exit
						Endif
					Next nY
					
					
					// Total de Arquivos Appendados
					nTAppend ++
					
					//
					// Executa o Append do Arquivo.
					//
					
					While TRB->(!Eof())     // Origem
						
						cConteudo:=SM0->M0_CODFIL+(&cIndice)
						
						// Verifico se o conteudo a ser apendado
						// ja nao existe.
						
						DbSelectArea(aArquivos[nX][1]) // Destino
						IF !MsSeek(cConteudo)
							// Grava Campo a Campo
							Reclock(aArquivos[nX][1],.T.)
							For cnt:= 1 to len(aHeaderDes)
								If "_FILIAL"$aHeaderDes[cnt]
									Field->&(aHeaderDes[cnt]):= xFilial(aArquivos[nX][1])
								ElseIf "PD8_FILEXP" $ aHeaderDes[cnt]
									Field->&(aHeaderDes[cnt]):= SM0->M0_CODFIL
								Else
									// Verifico se existe o Campo na base que sera appendada
									if Ascan(aHeaderOri,aHeaderDes[cnt]) # 0
										Field->&(aHeaderDes[cnt]):= TRB->&(aHeaderDes[cnt])
									Endif
								Endif
							Next cnt
							Msunlock()
						Endif
						
						DbSelectArea("TRB")
						TRB->(DBSKIP())
					End
					
					
					TRB->(DbCloseArea())
					aArquivos[nX][2]:=.T.
				//EndIf
			Endif
		EndIf
		
	Next nX
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se consegui travar o arquivo logo houve o append e posso lancar no arquivo  ³
//³ de controle.                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retirada a trava do SX2 porque estava bloqueando o acesso por outra estacao quando ³
//³executada alguma rotina em JOB.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If TravaX2()
	DbSelectArea(cAliasK)
	If !MsSeek(SM0->M0_CODIGO+SM0->M0_CODFIL)
		Reclock(cAliasK,.T.)
		Field->M0_CODIGO := SM0->M0_CODIGO
		Field->M0_CODFIL := SM0->M0_CODFIL
		Field->M0_FILIAL := SM0->M0_FILIAL
		Field->M0_NOME   := SM0->M0_NOME
		Field->M0_TOTAL  := nTAppend
		Msunlock()
		
		//Executa chamada para o assistente de instalacao
		KEXAA10()
	Endif
//Endif
Kx700AtuSF4()

FechaArq()

Return .T.
              


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ TravaX2  ³ Autor ³ Almeida          	  ³ Data ³ 03.04.00	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trava o SX2 para utilizacao Excluiva                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TravaX2()

Local _cSX2Filtro := SX2->(DbFilter())

dbSelectArea("SX2")
Set Filter to

If lTravaX2
	lTravaX2:=.T.
Else
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	#IFNDEF TOP
		dBSelectArea("SX2")
		dBCloseArea()
		
		cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
		
		dbUseArea( .T.,,cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )

		If Used()
		    DbSetOrder(1)
			lTravaX2:=.T.
		Else
			lTravaX2:=.F.
			
			MsgInfo( STR0001 + STR0002 + STR0003 +;
			STR0004 + STR0005 + STR0006 +;
			STR0007 + STR0008)
			
			// A  T  E  N  C  A  O "
			// Para Atualizar a  Base de Dados , o
			// sistema n„o poder  estar em uso por
			// outras esta‡”es. Neste momento est 
			// sendo aguardada a libera‡†o dos ar-
			// quivos. Tecle <Enter>  qdo todas as
			// esta‡”es j  estiverem fora do  sis-
			// tema p/ prosseguir c/ a atualiza‡†o
            
		    dbUseArea( .T.,,cArqSX2, "SX2", .T., .F. )			
		    DbSetOrder(1)		   
		Endif
   #ELSE
		lTravaX2:=.T.
	#ENDIF
Endif

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return(lTravaX2)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FechaArq ³ Autor ³ Almeida               ³ Data ³20/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a o fechamento das bases antes de sair.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FechaArq( )                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FechaArq()  

DbselectArea(cAliasK)
DbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retirada a trava do SX2 porque estava bloqueando o acesso por outra estacao quando ³
//³executada alguma rotina em JOB.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//If lTravaX2                              // Sx2 esta travado
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
   //³ Abre o SX2 compartilhado	³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   ljAbreCom()
//Endif
       
RestArea(cGetArea)

Return(.t.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OpenArq   ³ Autor ³ Almeida               ³ Data ³20/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza a Abertura do Arquivo de Controle de Appends       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³ Criar um arquivo no diretorio Sigaadv                      ³±±
±±³          ³ Com o seguinte nome  SIGAMAT.KOD e indice SIGAKOD.CDX      ³±±
±±³          ³ O objetivo deste arquivo e contralar todos os appends      ³±±
±±³          ³ que estao sendo efetuados no sistema atraves das           ³±±
±±³          ³ Bases Padroes.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OpenArq (lShared)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Correcoes ³ (18/03/02) - Colocar verificao de NETERR() e USED()        ³±±
±±³          ³ (Fongaro)    para a abertura do arquivo SIGAKOD.DBF        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Kodak                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OpenArq()

Local   lSucess     := .T.
Local   aArqCarga   := {}
Local   lShared     := .F.
Local   cArqFile    := "SIGAKOD.DBF"  // Os arquivos sao criados automaticamente no Sigaadv
Local   cArqCDx     := "SIGAKOD.CDX"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o arquivo existe antes de crialo                                ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cArqFile)
    AADD(aArqCarga,{"M0_CODIGO" ,"C",  2, 0})    // Matriz
    AADD(aArqCarga,{"M0_CODFIL" ,"C",  2, 0})    // Filial
    AADD(aArqCarga,{"M0_FILIAL" ,"C", 15, 0})    // Descricao Matriz
    AADD(aArqCarga,{"M0_NOME"   ,"C", 15, 0})    // Descricao Filial
    AADD(aArqCarga,{"M0_TOTAL"  ,"N", 15, 2})     // Total de Arquivos Appendados
				      
    dbCreate(cArqFile, aArqCarga, "DBFCDX")
    If NetErr()
       lSucess := .F.
    EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se consegui criar o arquivo e se existe o indice antes de criar    ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSucess .AND. !File(cArqCDx)    
   dbUseArea(.T., "DBFCDX", cArqFile, cAliasK , .F., .F.)
   If  NetErr() .OR. !USED()
       lSucess := .F.
   Else
       INDEX ON M0_CODIGO+M0_CODFIL TAG cArqCDx TO &cArqCdx
       dbSetOrder(1)
       If NetErr()
          lSucess := .F.
       EndIf
       dbCloseArea()
   EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ lSucess = .t. indica que existe o arquivo e o indice basta abrir ambos      ³                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lSucess
   dbUseArea(.T., "DBFCDX", cArqFile, cAliasK , .F., .F.)
   IF NETERR() .OR. !USED()
      lSucess := .F.
   ELSE
      dbClearIndex()
      dbSetIndex(cArqCDx)
      If NetErr()
         lSucess := .F.
      EndIf
   EndIf
ENDIF

Return(lSucess)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KValReg  ºAutor  ³Ronaldo             º Data ³  17/10/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se ultrapassou o numero de registros para a Empre-º±±
±±º          ³ sa Teste nos arquivos SB1,SA1,SD2,SL2 e SC6.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º               			ATUALIZACOES SOFRIDAS              			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º  Analista   ³ Data   ³ BOPS ³          Motivo da Alteracao            º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºDanilo Calil ³14.06.06³101216³Executa o MsSeek nos arquivos SD2 e SL2, º±±
±±º             ³        ³      ³se posicionar no final do arquivo, nao   º±±
±±º             ³        ³      ³executa o comando RecCount. Se tiver al- º±±
±±º             ³        ³      ³gum registro no arquivo, executa o Rec-  º±±
±±º             ³        ³      ³Count. Isto eh para evitar o problema do º±±
±±º             ³        ³      ³Bops 101216 para TOP.                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KValReg()

Local aArea 	:= GetArea()									//GetArea
Local lRet 		:= .T.											//Retorno da funcao
Local nContSD2  := 0											//RecCount do SD2
Local nContSL2	:= 0											//RecCount do SL2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Foram retirados as verificacoes de limite dos cadastros de produtos, clientes e itens do³
//³pedido de venda. Foi mantida a verificacao nos itens de orcamento (SL2) e itens da nf de³
//³venda (SD2), aumentando para 5000 registros em cada arquivo.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SD2")
MsSeek(xFilial("SD2"),.T.)
If !EOF()
	nContSD2 := SD2->(RecCount())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se ultrapassou o numero de registros permitidos no SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nContSD2 > 5000
		lRet := .F.
	EndIf
EndIf

If lRet
	DbSelectArea("SL2")
	MsSeek(xFilial("SL2"),.T.)
	If !EOF()
		nContSL2 := SL2->(RecCount())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se ultrapassou o numero de registros permitidos no SL2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nContSL2 > 5000
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea)

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BuscaPD8 ºAutor  ³Ronaldo             º Data ³  07/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existem dados no PD8.						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaPD8()

Local lRet := .T.

DbSelectArea("PD8")
DbGoTop()
If EOF()
	lRet := .F.
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BuscaPE9 ºAutor  ³Priscila            º Data ³  20/08/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existem dados no PE9.				          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±	
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaPE9()

Local lRet := .T.

DbSelectArea("PE9")
DbGoTop()
If EOF()
	lRet := .F.
EndIf

Return(lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Kx700AtuSF4³ Autor ³Fernando Machima     ³ Data ³ 11/04/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa a atualizacao do campo F4_FILIAL devido a mudanca  ³±±
±±³          ³ do arquivo de Exclusivo para Compartilhado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Kx700AtuSF4()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ KEXA700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function Kx700AtuSF4()
Local _aArea       := GetArea()   //Area inicial
Local _aTES        := {}          //Array com os TES que serao atualizados
Local _aTESPad     := {}          //Array com os TES padroes compartilhados, criados pelos arquivos padroes e TES de outras filiais
Local _nX                         //Controle do loop
Local _lContinua   := .F.        //Determina se deve executar a atualizacao do arquivo SF4. O SF4 deve estar compartilhado
Local _lNaoAtu     := .F.        //Determina que algum TES nao foi atualizado na base de dados                     
Local _lAtuSX2     := .F.        //Controla se o X2_MODO do arquivo SF4 foi modificado para Compartilhado 
Local _cBuild      := GetBuild() //Versao da build
Local _cTexto      := ""

SX2->(DbSetOrder(1))
If SX2->(MsSeek("SF4"))  
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Somente atualiza o X2_MODO do arquivo de TES se a versao da build for maior do que "7.00.050228P"-CD KRMS de 29/04/2005³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If _cBuild >= "7.00.050228P" .AND. SX2->X2_MODO == "E"
      RecLock("SX2",.F.)
      SX2->X2_MODO  := "C"   
      MsUnlock()
      _lAtuSX2      := .T.
      _cTexto       := OemToAnsi(STR0100)+Dtos(dDatabase)+" "+Time()+" "+cUserName+" "+SX2->X2_CHAVE+Chr(13)+Chr(10) //"Atualiza X2_MODO   : "
      Kx700GrvLog(_cTexto)
   EndIf   
   _lContinua  := SX2->X2_MODO == "C"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
//³O programa vai considerar o TES da primeira filial encontrada. Os TES das demais filiais serao excluidos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lContinua
	DbSelectArea("SF4")
	DbSetOrder(1)
	//Tem que posicionar no primeiro registro independente da filial
	DbGoTop()
	While !Eof()
	   //Armazena os TES exclusivos de uma das filiais
	   If !Empty(SF4->F4_FILIAL)
	      If Ascan(_aTES,{|x| x[2] == SF4->F4_CODIGO } ) == 0
		     Aadd(_aTES,{SF4->F4_FILIAL,SF4->F4_CODIGO})
		  Else
		     Aadd(_aTESPad,{SF4->F4_FILIAL,SF4->F4_CODIGO})
		  EndIf
	   Else
	      Aadd(_aTESPad,{SF4->F4_FILIAL,SF4->F4_CODIGO})
	   EndIf
			
	   DbSkip()
	End
		
	//Verifica se existe algum TES exclusivo(de uma filial). Se nao existir, a atualizacao ja foi feita
	If Len(_aTES) > 0
	   //Exclui os TES padroes sem filial e das outras filiais, porque deve prevalecer os TES do cliente e nao os padroes
	   //O array _aTESPad contem os TES que serao excluidos da base
	   For _nX := 1 to Len(_aTESPad)
	      If MsSeek(_aTESPad[_nX,1]+_aTESPad[_nX,2])
		     RecLock("SF4",.F.)
			 DbDelete()
			 MsUnLock()
			 _cTexto       := OemToAnsi(STR0101)+Dtos(dDatabase)+" "+Time()+" "+cUserName+" "+; //"Atualiza SF4       : "
				              _aTESPad[_nX,1]+_aTESPad[_nX,2]+Chr(13)+Chr(10)				
	      Else
	         _cTexto       := OemToAnsi(STR0103)+Dtos(dDatabase)+" "+Time()+" "+cUserName+" "+; //"Nao atualiza SF4       : "
			                   _aTESPad[_nX,1]+_aTESPad[_nX,2]+Chr(13)+Chr(10)			    	
			 _lNaoAtu      := .T.                     
		  EndIf
	      Kx700GrvLog(_cTexto)			
	   Next _nX
	   //Atualizar o campo F4_FILIAL dos TES cadastrados
	   For _nX := 1 to Len(_aTES)
	      If MsSeek(_aTES[_nX,1]+_aTES[_nX,2])
		     RecLock("SF4",.F.)
			 SF4->F4_FILIAL  := "  "
			 MsUnLock()
			 _cTexto       := OemToAnsi(STR0102)+Dtos(dDatabase)+" "+Time()+" "+cUserName+" "+; //"Atualiza filial SF4: "
				              _aTES[_nX,1]+_aTES[_nX,2]+Chr(13)+Chr(10)
	      Else
		     _cTexto       := OemToAnsi(STR0104)+Dtos(dDatabase)+" "+Time()+" "+cUserName+" "+; //"Nao atualiza filial SF4: "
			                   _aTES[_nX,1]+_aTES[_nX,2]+Chr(13)+Chr(10)                    
			 _lNaoAtu      := .T.                     			                     
		  EndIf
	      Kx700GrvLog(_cTexto)							
	   Next _nX
	EndIf
EndIf

If _lNaoAtu
   //"Ocorreram inconsistencias na atualizacao do arquivo de TES. Favor entrar em contato com o Suporte KRMS."        
   MsgStop(OemToAnsi(STR0105))     
ElseIf _lAtuSX2
   //"Arquivo de TES atualizado! Favor finalizar o sistema e entrar novamente para concluir a atualizacao."
   //"Este procedimento deve ser executado para que o sistema opere corretamente." 	    
   MsgStop(OemToAnsi(STR0098)+Chr(13)+Chr(10)+OemToAnsi(STR0099))  
EndIf

RestArea(_aArea) 

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Kx700GrvLoºAutor  ³Fernando Machima    º Data ³  19/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao do arquivo de log para documentar as operacoes rea-º±±
±±º          ³ lizadas na atualizacao do arquivo SF4                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA700                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Kx700GrvLog(cTexto)

Local cStartPath := Upper(GetSrvProfString("STARTPATH",""))
Local cArqLog    := cStartPath+"LogSF4.log"
Local nHandle 

If !File(cArqLog)                     
   nHandle := FCreate(cArqLog)
Else
	nHandle := FOpen(cArqLog,1)
	FSeek(nHandle,0,2)
EndIf

fWrite(nHandle,cTexto,Len(cTexto))          
FClose(nHandle)    

Return .T.
