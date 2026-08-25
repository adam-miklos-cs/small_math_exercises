class Suitor:
    def __init__(self, id, preference_list):
        self._prefs = list(preference_list)
        self._id = id
        self._pref_ind = 0

    def preference(self):
        return self._prefs[self._pref_ind]

    def post_rejection(self):
        self._pref_ind += 1

    @property
    def preference_list(self):
        return self._prefs

    @property
    def id(self):
        return self._id


class Suited:
    def __init__(self, id, preference_list):
        self._prefs = list(preference_list)
        self._id = id
        self._current_suitors = set()
        self._held = None

    def reject(self):
        if len(self._current_suitors) == 0:
            return set()

        self.held = min(
            self._current_suitors,
            key=lambda suitor: self.preference_list.index(suitor.id)
        )

        rejected = self._current_suitors - set([self.held])
        self._current_suitors = set([self.held])

        return rejected

    def add(self, suitor):
        self._current_suitors.add(suitor)

    @property
    def preference_list(self):
        return self._prefs

    @property
    def id(self):
        return self._id


def stable_marriage(suitors, suiteds):
    unassigned = set(suitors)

    while len(unassigned) > 0:
        for suitor in unassigned:
            next_to_propose_to = suiteds[suitor.preference()]
            next_to_propose_to.add(suitor)

        unassigned = set()

        for suited in suiteds:
            unassigned |= suited.reject()

        for suitor in unassigned:
            suitor.post_rejection()

    return dict([(suited.held, suited) for suited in suiteds])


