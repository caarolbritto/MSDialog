#Include "PROTHEUS.CH"
/*
Tela MSDialog - Tela simples de Cadastro de Alunos
*/
User Function DlgAluno()
//Local oButton1
Local oButton2
Local oGet1 
Local oGet2
Local oGet3
Local oGet4
Local oGet5
Local oSay1
Local oSay2
Local oSay3
Local oSay4
Local oSay5
Local nAltura := 300
Local nLargura := 500
Private cGet1 := GETSXENUM("SZ2","Z2_CODIGO ") //numeracao automatica
Private cGet2 := space(100)
Private dGet3 := Date()
Private cGet4 := space(14)
Private cGet5 := space(100)

Static oDlg

  DEFINE MSDIALOG oDlg TITLE "Cadastro de Alunos" FROM 000, 000  TO nAltura, nLargura COLORS 0, 16777215 PIXEL

    @ 015, 011 SAY oSay1 PROMPT "Codigo do aluno" SIZE 057, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 035, 011 SAY oSay2 PROMPT "Nome do aluno" SIZE 048, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 073, 011 SAY oSay3 PROMPT "Data de nascimento" SIZE 056, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 093, 011 SAY oSay4 PROMPT "CPF do aluno" SIZE 054, 009 OF oDlg COLORS 0, 16777215 PIXEL
    @ 055, 011 SAY oSay5 PROMPT "Nome do Responsavel" SIZE 057, 010 OF oDlg COLORS 0, 16777215 PIXEL

    @ 015, 072 MSGET oGet1 VAR cGet1 SIZE 048, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 035, 072 MSGET oGet2 VAR cGet2 SIZE 157, 011 OF oDlg COLORS 0, 16777215 PIXEL
    @ 073, 072 MSGET oGet3 VAR dGet3 SIZE 057, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 093, 072 MSGET oGet4 VAR cGet4 SIZE 089, 010 OF oDlg PICTURE "@R 999.999.999-99" COLORS 0, 16777215 PIXEL
    @ 055, 072 MSGET oGet5 VAR cGet5 SIZE 157, 010 OF oDlg COLORS 0, 16777215 PIXEL

    //@ 087, 107 BUTTON oButton1 PROMPT "Sair" SIZE 031, 010 OF oDlg PIXEL
    @ 125, 157 BUTTON oButton2 PROMPT "Gravar dados do aluno" SIZE 067, 011 OF oDlg ACTION fGRAVA() PIXEL

  ACTIVATE MSDIALOG oDlg CENTERED

Return

Static Function fGRAVA()

    Local lRet := .F.

    DbSelectArea('SZ2')
    
    If RecLock('SZ2', .T.) //Trava a tabela para inserir um registro
        SZ2->Z2_CODIGO := cGet1
        SZ2->Z2_NOME := cGet2
        SZ2->Z2_NASCIM := dGet3
        SZ2->Z2_CPF := cGet4
        SZ2->Z2_NOMRESP := cGet5

        SZ2->(MsUnlock()) //destrava a tabela
        MsgInfo("Registro gravado com sucesso!", "Atencao!")
    
        //ConfirmSx8() funcao que confirma a proxima numeracao
    Else
        MsgInfo("Nao foi possivel fazer a operacao!", "Atencao!")
    EndIf

    SZ2->(DBCloseArea()) //fecha a tabela SZ2

Return lRet
