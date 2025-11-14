#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"  
#INCLUDE "PROTHEUS.CH"
Static aCt5 := {}	 // Variavel para armazenar os lancamentos padroes envolvidos na rotina - Melhora de perfomance na DetProva para SigaCtb

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M330JCTB  ³ Autor ³Rodrigo de A Sartorio  ³ Rev. ³09.08.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de contabilizacao atraves de job                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cEmp     - Empresa                                           ³±±
±±³          ³cFil     - Filial                                            ³±±
±±³          ³cNomTRC  - Dados dos arquivos de contabilidade               ³±±
±±³          ³cNomTRC1 - Indice dos arquivos de contabilidade              ³±±
±±³          ³cChave   - Chave de posicionamento da tabela TRC             ³±±
±±³          ³nTotRegs - Total de registros a serem processados            ³±±
±±³          ³nz       - 1o. Contador da thread em operacao                ³±±            
±±³          ³nx       - 2o. Contador da thread em operacao                ³±±            
±±³          ³nHdlPRV  - Identificador do arquivo                          ³±±            
±±³          ³cLoteAtf - Lote do Ativo                                    ³±±            
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A370JCTB(cEmp,cFil,cNomTrc,cNomTRC1,cChave,nTotRegs,nZ,nX,nHdlPrv,cLoteAtf,cArquivo,aDadosProva,dData,lUsaFlag, __lConOut)
// Variaveis que controlam valor dos lancamentos
LOCAL nValLancto:=0
LOCAL nTotal    :=0
LOCAL nCount    :=0

// Arquivos de Dados
LOCAL cJobFile		:= ""
LOCAL nHdl			:= 0
Local cJobFileA	:= ""
LOCAL nHdlA			:= 0

LOCAL cAliasTRC := GetNextAlias()

//Retorna o StartPath
LOCAL cStartPath := GetSrvProfString("Startpath","")
Local aFlagCTB := {}
Local cArray :=""
Local nArray :=0

Default lUsaFlag := .F. // Controle de Flags do CTB
Default dData := dDataBase

//Seta job para nao consumir licensas
RpcSetType(3)

// Seta job para empresa filial desejada
RpcSetEnv( cEmp, cFil,,,'ATF')

// Abre tabela em modo compartilhado
dbUseArea(.T.,,cNomTRC,cAliasTRC,.T.)
dbSetIndex(cNomTRC1+OrdBagExt())
dbSetOrder(1)

//Alterada database para a database escolhida pelo usuário na ATFA370   
ddatabase := dData

// Posiciona no registro inicial
(cAliasTRC)->(dbSeek( cFil + cChave ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o semaforo para controle do JOB                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if __lConOut
	CONOUT("A370JCTB | "+ALLTRIM(STR(ThreadId())) + " Cria o semaforo para controle do JOB " + Time() + " " + ALLTRIM(STR(Seconds())))
endif	

cJobFile	:=	cStartPath + "mj"  + cEmp + cFil + StrZero(nz,3,0) + StrZero(nx,3,0) + ".job"
if file( cJobFile )
	fErase("mj" + cEmp + cFil + StrZero(nz,3,0) + StrZero(nx,3,0) + ".job")
endif

cJobFileA := cStartPath + "mjA" + cEmp + cFil + StrZero(nz,3,0) + StrZero(nx,3,0) + ".job"
if file( cJobFileA )
	fErase( cJobFileA )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza dados do semaforo                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdl	:= MSFCreate( cJobFile  )
nHdlA	:= MSFCreate( cJobFileA ) // Usado na funcao GravaFlag

fWrite(nHdl, cFil)                  		// Filial          02  
fWrite(nHdl, StrZero(nHdlPRV, 10, 0))   	// ID do arquivo   10	
fWrite(nHdl, PADR(cLoteAtf, 15))     		// Lote do arquivo 15
if __lConOut
	CONOUT("A370JCTB | "+ALLTRIM(STR(ThreadId())) + " Init LOOP DetProva " + Time() + " " + ALLTRIM(STR(Seconds())))
endif	
While !KillApp() .And. !(cAliasTRC)->(Eof()) .And. nCount < nTotRegs

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Checa se deve processar registro                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//-- Posiciona registro na tabela SB1
	SN3->(dbGoto((cAliasTRC)->TRC_RECSN3))
	//-- Posiciona registro na tabela SF4
	SN4->(dbGoto((cAliasTRC)->TRC_RECSN4))
	//-- Posiciona registro na tabela SN1
	SN1->(dbGoto((cAliasTRC)->TRC_RECSN1))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento p/utilizacao do controle de flags do CTB                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaFlag
		aAdd( aFlagCTB, {"N4_DCONTAB", dDataBase, "SN4", SN4->(Recno()) ,0,0,0})
	EndiF

	//-- Gera lancamento 
	nValLancto := DETPROVA(nHdlPrv,(cAliasTRC)->TRC_LANTRC,"ATFA370",cLoteAtf,,,,,,aCt5,,@aFlagCTB,,aDadosProva)
	nTotal += nValLancto
	
	If !lUsaFlag
		If nValLancto > 0 .And. RecLock("SN4")
			Replace N4_DCONTAB With dDataBase
			SN4->(MsUnlock())
		Endif	
	Endif
   
	nCount ++
	dbSelectArea(cAliasTRC)
	(cAliasTRC)->(dbSkip())
End  
if __lConOut
	CONOUT("A370JCTB | "+ALLTRIM(STR(ThreadId())) + " Exit LOOP DetProva " + Time() + " " + ALLTRIM(STR(Seconds())))
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza dados do semaforo e fecha semaforo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fWrite(nHdl, StrZero(nTotal, 18, 0))						// Total				18
fWrite(nHdl, PADR(cArquivo, 20))							// Arquivo				20
nArray :=1
While nArray <= len(aDadosProva)
	cArray:= aDadosProva[nArray]+"|"
	nArray ++
Enddo
fWrite(nHdl, Pad(cArray, 80 ) )		// aDadosProva			80
fClose( nHdl )

//Tratamento da gravacao do aFlagCTB

if __lConOut
	CONOUT("A370JCTB | "+ALLTRIM(STR(ThreadId())) + " GravaFlag com " + alltrim(str(len(aFlagCTB))) + " registros " + Time() + " " + ALLTRIM(STR(Seconds())))
endif
GravaFlag( nHdlA, aFlagCTB, cStartPath, cEmp, cFil, nZ, nX  ) 

//Encerra o semaforo
fClose( nHdlA )

RpcClearEnv()
//Finalizacao
RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunction  ³GravaFlag ºAutor  ³Microsiga           º Data ³  09/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaFlag( nHdl, aFLAGCTB, cStartPath, cEmp, cFil, nZ, nX )
Local i				:= 0
Local lResult		:= .F.

Default aFlagCTB := {}

	if len( aFlagCTB ) > 0

		//Atualiza dados do semaforo
		for i := 1 to Len( aFlagCTB )
			fWrite( nHdl,       aFLAGCTB[ i,1 ] )
			fWrite( nHdl, DTOC( aFLAGCTB[ i,2 ] ) )
			fWrite( nHdl,       aFLAGCTB[ i,3 ] )
			fWrite( nHdl,  STR( aFLAGCTB[ i,4 ], 10, 0 )  )
			fWrite( nHdl,  STR( aFLAGCTB[ i,5 ], 10, 0 )  )
			fWrite( nHdl,  STR( aFLAGCTB[ i,6 ], 10, 0 )  )
			fWrite( nHdl,  STR( aFLAGCTB[ i,7 ], 10, 0 )  )
			fWrite( nHdl, CRLF )
		next i
		
		lResult := .T.
	endif

Return ( lResult )
