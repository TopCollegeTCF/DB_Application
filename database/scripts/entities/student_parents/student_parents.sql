create table student_parents(
  id int not null auto_increment primary key,
  student_id int not null unique,
  parent_id int not null unique,
  relation ENUM('mother','father','guardian'),
  
	CONSTRAINT student_id FOREIGN KEY (student_id) REFERENCES student (id) ON UPDATE CASCADE, 
	CONSTRAINT parent_id FOREIGN KEY (parent_id) REFERENCES parents (id) ON DELETE CASCADE
); 
comment ='связь студент-родитель';
