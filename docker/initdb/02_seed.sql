-- docker/initdb/02_seed.sql

USE appdb;

INSERT INTO users (username, email)
VALUES 
  ('mover', 'mover@example.com'),
  ('admin', 'admin@example.com');

INSERT INTO posts (user_id, title, content)
VALUES
  (1, '첫 번째 글', '무버님의 첫 번째 샘플 포스트입니다.'),
  (1, '두 번째 글', 'MariaDB Docker 자동 초기화 예시입니다.'),
  (2, '관리자 글', 'admin 계정이 작성한 게시물입니다.');
