;Domain description 
;Describe the relations and transitions that can occur
(define (domain liftDomain) ; Domain name must match problem’s  
; Define what the planner must support to execute this domain  
  (:requirements    
    :strips ; basic preconditions and effects
    :negative-preconditions ; to use not in preconditions;    
    :equality ;to use = in preconditions  
    :disjunctive-preconditions
   ) 
  (:predicates
    (truck ?t)
	(container ?c)
	(dock ?d)
	
	(at ?c ?d)
	(has ?t ?c)
	(free ?t)
	(on ?c1 ?c2)
	(top ?c)
	(on_ground ?c)
	(road ?d1 ?d2)
  )  
  
  (:action move_truck    ; Define actions
	:parameters (?t ?current ?destination) 
    ;Only conjunction or atomic preconditions are supported    	
    :precondition 
      (and (truck ?t) (dock ?current) (dock ?destination) (at ?t ?current) (or (road ?current ?destination) (road ?destination ?current) ) )
    :effect 
      (and
        (at ?t ?destination)
        (not (at ?t ?current))
      )
  )
  
  (:action load_truck_from_ground    ; Define actions
	:parameters (?c ?t ?d)
	;Only conjunction or atomic preconditions are supported    	
    :precondition 
      (and (truck ?t) (container ?c) (dock ?d) (at ?t ?d) (at ?c ?d) (top ?c) (on_ground ?c) (free ?t))  
    :effect 
      (and 
        (has ?t ?c) 
        
        (not (at ?c ?d))
        (not (on_ground ?c))
        (not (top ?c))
        (not (free ?t))
      )
  )  
  
  (:action unload_truck_on_ground    ; Define actions
	:parameters (?c ?t ?d)
	;Only conjunction or atomic preconditions are supported    	
    :precondition 
      (and (truck ?t) (container ?c) (dock ?d) (at ?t ?d) (has ?t ?c))
    :effect 
      (and
        (at ?c ?d)
        (on_ground ?c)
        (top ?c)
        (free ?t)
        
        (not (has ?t ?c))
      )
  )
  
  (:action stack
    :parameters (?top ?bottom ?t ?d)
    :precondition 
      (and (truck ?t) (container ?top) (container ?bottom) (dock ?d) (at ?t ?d) (at ?top ?d) (at ?bottom ?d) (top ?top) (top ?bottom) (on_ground ?top))
    :effect 
      (and
        (on ?top ?bottom)
        
        (not (on_ground ?top))
        (not (top ?bottom))
      )     
  )
  
  (:action unstack
    :parameters (?top ?bottom ?t ?d)
    :precondition 
      (and (truck ?t) (container ?top) (container ?bottom) (dock ?d) (at ?t ?d) (at ?top ?d) (at ?bottom ?d) (top ?top) (on ?top ?bottom)) 
    :effect 
      (and
        (on_ground ?top)
        (top ?bottom)
        
        (not (on ?top ?bottom))
      )     
  )
)
