from sqlalchemy import text
from .app import db


def supprimer_festival(id_fest):
    id_journees = db.session.execute(
        text("SELECT idJournee FROM ESTPROGRAMMEE WHERE idFest = :id_f"),
        {"id_f": id_fest}
    ).scalars().all()

    id_events = []
    for id_j in id_journees:
        id_events.extend(
            db.session.execute(
                text("SELECT idEvent FROM SEDEROULE WHERE idJournee = :id_j"),
                {"id_j": id_j}
            ).scalars().all()
        )

    num_billets = set(
        db.session.execute(
            text("SELECT numBillet FROM ACCES_FEST WHERE idFest = :id_f"),
            {"id_f": id_fest}
        ).scalars().all()
    )

    for num_b in num_billets:
        db.session.execute(text("DELETE FROM BILLET WHERE numBillet = :b"), {"b": num_b})

    for id_e in id_events:
        db.session.execute(
            text("DELETE FROM EVENEMENT WHERE idEvent = :id_e"),
            {"id_e": id_e}
        )

    for id_j in id_journees:
        db.session.execute(
            text("DELETE FROM JOURNEE WHERE idJournee = :id_j"),
            {"id_j": id_j}
        )

    db.session.execute(
        text("DELETE FROM FESTIVAL WHERE idFest = :id_f"),
        {"id_f": id_fest}
    )