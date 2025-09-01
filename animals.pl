%Facts : Animals Classification

bird(sparrow).
bird(penguin).
bird(owl).

mammal(tiger).
mammal(cow).
mammal(elephant).

reptile(crocodile).
reptile(snake).

%Properties

fly(sparrow).
fly(owl).

lays_eggs(sparrow).
lays_eggs(penguin).
lays_eggs(crocodile).
lays_eggs(snake).

milk(tiger).
milk(cow).
milk(elephant).

feather(sparrow).
feather(penguin).
feather(owl).

scales(snake).
scales(crocodile).

%Rules

% An Animal is a Vertedrate if it is a Bird,mammal,reptile.

vertedrate(X):-bird(X).
vertedrate(X):-mammal(X).
vertedrate(X):-reptile(X).

% An Animal is Warm Blooded if it is bird or mammal.

warm_blooded(X):-bird(X).
warm_blooded(X):-mammal(X).


% An Animal if Cold Blooded.

cold_blooded(X):-reptile(X).


% An Animal Can Fly It's is a Bird and has propery has fly.

flys(X):-bird(X),fly(X).