
package model;

public class Matricula {
    
    private Aluno aluno;
    private Turma turma;

    public Aluno getAluno() {
        return aluno;
    }

    public void setAluno(Aluno aluno) {
        this.aluno = aluno;
    }

    public Turma getTurma() {
        return turma;
    }

    public void setTurma(Turma turma) {
        this.turma = turma;
    }

    @Override
    public String toString() {
        return "Matricula{" + "aluno=" + aluno + ", turma=" + turma + '}';
    } 
}
