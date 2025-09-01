%6.Represent and solve a basic logic puzzle (e.g., who owns the zebra?).

solve(ZebraOwner, WaterDrinker) :-
    Houses = [house(_, norwegian, _, _, _),
              house(_, _, _, _, _),
              house(_, _, _, milk, _),
              house(_, _, _, _, _),
              house(_, _, _, _, _)],
    
    % 1. The Englishman lives in the red house.
    member(house(red, englishman, _, _, _), Houses),

    % 2. The Spaniard owns the dog.
    member(house(_, spaniard, dog, _, _), Houses),

    % 3. Coffee is drunk in the green house.
    member(house(green, _, _, coffee, _), Houses),

    % 4. The Ukrainian drinks tea.
    member(house(_, ukrainian, _, tea, _), Houses),

    % 5. The green house is immediately to the right of the ivory house.
    right_of(house(green, _, _, _, _), house(ivory, _, _, _, _), Houses),

    % 6. The Old Gold smoker owns snails.
    member(house(_, _, snails, _, old_gold), Houses),

    % 7. Kools are smoked in the yellow house.
    member(house(yellow, _, _, _, kools), Houses),

    % 8. Milk is drunk in the middle house (already set in position 3 above).

    % 9. The Norwegian lives in the first house (already set in position 1).

    % 10. The man who smokes Chesterfields lives in the house next to the man with the fox.
    next_to(house(_, _, _, _, chesterfields), house(_, _, fox, _, _), Houses),

    % 11. Kools are smoked in the house next to the house where the horse is kept.
    next_to(house(_, _, _, _, kools), house(_, _, horse, _, _), Houses),

    % 12. The Lucky Strike smoker drinks orange juice.
    member(house(_, _, _, orange_juice, lucky_strike), Houses),

    % 13. The Japanese smokes Parliaments.
    member(house(_, japanese, _, _, parliaments), Houses),

    % 14. The Norwegian lives next to the blue house.
    next_to(house(_, norwegian, _, _, _), house(blue, _, _, _, _), Houses),

    % Find who owns the zebra and who drinks water.
    member(house(_, ZebraOwner, zebra, _, _), Houses),
    member(house(_, WaterDrinker, _, water, _), Houses).

% Helper predicate: House A is immediately to the right of House B
right_of(A, B, List) :-
    nextto(B, A, List).

% Helper predicate: House A is next to House B (either left or right)
next_to(A, B, List) :-
    nextto(A, B, List);
    nextto(B, A, List).

% Define nextto/3 if not provided by your Prolog system
nextto(X, Y, [X, Y | _]).
nextto(X, Y, [_ | Tail]) :-
    nextto(X, Y, Tail).
