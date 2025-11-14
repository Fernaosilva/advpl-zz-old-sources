#Include 'Protheus.ch'
#Include 'UPDMNTCH.CH'
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDTCP02
Inclusão do campo TR9_NUMCAL

@author William Rozin Gaspar
@since 06/06/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMNT96()
    Local cModulo := "MNT"
    Local bPrepar := {|| MNT96() }
    Local nVersao := 1
        
    NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MNT96
Funcao que carrega variáveis para alteração do dicionário.

@author William Rozin Gaspar
@since 06/06/2014
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MNT96()
//-------------------------------------------
//Variáveis PRIVATE utilizadas pelo NGCRIUPD
//------------------------------------------- 
    aSX2 := {}
    aSX3 := {}
    aSx3Alter := {}
    aHelp := {}
//--------------------------
//Prepara a tabela SX2
//--------------------------
    aAdd(aSX2,{"TR9"})
    aAdd(aSX2,{"TTO"})

//-----------------
//Inclui novo campo
//-----------------
    aAdd(aSX3, {'TR9',NIL,'TR9_NUMCAL','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
    STR0051,STR0051,STR0051,; //Tit. Port.,Tit.Esp.,Tit.Ing.
    STR0455,STR0455,STR0455,;//Desc. Port.,Desc.Esp.,Desc.Ing.
    '@!',;//Picture
    '',;//Valid
    X3_EMUSO_USADO,;//Usado
    '',;//Relacao
    '',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
    'S','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
    '',;    //VldUser
    '','','',;//Box Port.,Box Esp.,Box Ing.
    '','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
    'N','','','',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

//-------------------------------
//Inclui help para o campo criado
//-------------------------------                
    aAdd(aHelp,{"TR9_NUMCAL",STR0454})

//-------------------------------
//Altera tabela TTO
//-------------------------------      
    aAdd(aSx3Alter,{"TTO","TTO_EXECUT","X3_USADO",X3_EMUSO_USADO})
    aAdd(aSx3Alter,{"TTO","TTO_EXECUT","X3_RESERV",X3_USADO_RESERV})
    aAdd(aSx3Alter,{"TTO","TTO_EXECUT","X3_OBRIGAT",""})

Return