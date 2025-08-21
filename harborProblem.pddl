(define (problem liftProblem)
  (:domain liftDomain)

  (:objects
    t
    c1 c2 c3
    d1 d2 d3
  )

  (:init
    (truck t)
    
    (container c1)
    (container c2)
    (container c3)
    
    (dock d1)
    (dock d2)
    (dock d3)
  
    (at t d2)
    (free t)
    
    (at c2 d2)
    (on_ground c2)
    (top c2)
    
    (at c1 d1)
    (at c3 d1)
    (on_ground c1)
    (top c3)
    (on c3 c1)
    
    (road d1 d2)
    (road d1 d3)
    
    (road d2 d1)
    (road d3 d1)
  )

  (:goal
    (and
      (at t d1)
      (free t)
      
      (at c1 d3)
      (at c2 d3)
      (at c3 d3)
      
      (on_ground c3)
      (on_ground c2)
      (on c1 c2)
      (top c1)
    )
  )
)
