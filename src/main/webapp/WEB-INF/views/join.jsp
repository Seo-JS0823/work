<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link rel="stylesheet" href="/css/reset.css">
	<link rel="stylesheet" href="/css/keyframe.css">
	<title>Work Calendar</title>
<style>
	.join-box {
		position: relative;
		width: 50rem;
		height: auto;
		margin: 0 auto;
		background-color: #fafafa;
		border: 1px solid #ddd;
		border-radius: 1rem;
		overflow: hidden;
	}
	.join-header {
		position: absolute;
		width: 100%;
		height: auto;
		padding: 0.6rem 6rem;
		background-color: #72aee6;
		display: flex;
		justify-content: space-between;
	}
	.join-header h1 {
		font-size: 2rem;
		color: white;
	}
	.join-header button {
		font-size: 1.4rem;
		background-color: #DC3545;
		color: white;
		border-radius: 0.6rem;
		cursor: pointer;
	}
	.join-content {
		width: 100%;
		height: auto;
		padding-top: 10rem;
		padding-left: 6rem;
		padding-right: 6rem; 
	}
	.join-input,
	.join-btns {
		width: 100%;
		height: auto;
		padding: 0.6rem;
		display: flex;
		flex-direction: column;
		gap: 0.4rem;
	}
	.join-input h3 {
		margin-left: 1rem;
		font-size: 1.4rem;
	}
	.join-input input[type=text],
	.join-input input[type=password] {
		width: 100%;
		height: 3rem;
		border: 1px solid #333;
		border-radius: 0.6rem;
	}
	.join-input p {
		height: 2rem;
		margin-left: 1rem;
		font-size: 1.2rem;
	}
	.join-btns button {
		width: 50%;
		height: 3rem;
		margin: 6rem auto 0 auto;
		border-radius: 0.8rem;
		background-color: #76aee6;
		font-size: 1.6rem;
		color: white;
		cursor: pointer;
	}
	@media (width < 600px) {
		html {
			font-size: 8px;
		}
		.nav {
			padding: 0;
		}
		.nav-item input[type=text] {
			width: 100%;
		}
		.join-box {
			width: 100%;
		}
	}
</style>
</head>
<body>
	<div class="container">
		<div class="join-box">
			<div class="join-header">
				<h1> Project Name 회원가입 </h1>
				<button id="login-location"> 뒤로가기 </button>
			</div>
			<div class="join-content">
				<div class="join-input">
					<h3> 성함 </h3>
					<input type="text" id="name" placeholder="성함을 입력해 주세요.">
					<p id="name-valid"></p>
				</div>
				<div class="join-input">
					<h3> 부서 </h3>
					<input type="text" id="part" placeholder="소속 부서를 입력해 주세요.">
					<p id="part-valid"></p>
				</div>
				<div class="join-input">
					<h3> 아이디 </h3>
					<input type="text" id="id" placeholder="아이디를 입력해 주세요.">
					<p id="id-valid"></p>
				</div>
				<div class="join-input">
					<h3> 비밀번호 <span style="font-size: 1.1rem; color: #dc3545;">영문, 숫자, 특수문자를 하나씩 포함한 10글자 이상.</span> </h3>
					<input type="text" id="password" placeholder="비밀번호를 입력해 주세요.">
					<p id="password-valid"></p>
				</div>
				<div class="join-btns">
					<button id="join">회원가입</button>
				</div>
			</div>
		</div>
	</div>
<script>
	const member = { 'name': undefined, 'part': undefined, 'id': undefined, 'password': undefined };
	
	// Name : 성함, Part : 부서, Id : 아이디, Password: 비밀번호
	const name = document.getElementById('name');
	name.addEventListener('change', (e) => {
		if(valid({ 'msg':'성함', 'value':name.value })) {
			validText('name', 'name-valid', '#00ba37', '✔');
		} else {
			validText('name', 'name-valid', '#dc3545', '성함을 입력해 주세요.');
			e.preventDefault();
		}
	});
	
	const part = document.getElementById('part');
	part.addEventListener('change', (e) => {
		if(valid({ 'msg':'부서명', 'value':part.value })) {
			validText('part', 'part-valid', '#00ba37', '✔');
		} else {
			validText('part', 'part-valid', '#dc3545', '부서명을 입력해 주세요.');
			e.preventDefault();
		}
	});
	
	const id = document.getElementById('id'); // TODO: ID API 호출해서 검사
	id.addEventListener('change', () => {
		if(valid({ 'msg':'아이디', 'value':id.value })) {
			validText('id', 'id-valid', '#00ba37', '사용가능한 아이디 입니다.');
		} else {
			validText('id', 'id-valid', '#dc3545', '아이디를 입력해 주세요.');
		}
	});
	
	const password = document.getElementById('password');
	password.addEventListener('change', () => {
		if(valid({ 'msg':'비밀번호', 'value':password.value })) {
			validText('password', 'password-valid', '#00ba37', '사용가능한 비밀번호 입니다.', true, /^(?=.*[a-zA-Z])(?=.*\d)(?=.*[~@#$!%*?&])[a-zA-Z\d~@#$!%*?&]{8,}$/);
		} else {
			validText('password', 'password-valid', '#dc3545', '비밀번호를 입력해 주세요.');
		}
	});
	
	// 회원가입 버튼
	const join = document.getElementById('join');
	join.addEventListener('click', (e) => {
		
		for(const [name, value] of Object.entries(member)) {
			console.log(`\${name}:\${value}`);
			if(!value) {
				alert('입력값을 제대로 입력해주세요.');
				document.getElementById(name).focus();
				e.preventDefault();
				return;
			}
		}
		
	});
	
	// 뒤로가기 버튼
	const loginlocation = document.getElementById('login-location');
	loginlocation.addEventListener('click', () => {
		window.location.href = '/auth/login';
	});
	
	// 유틸 함수 들
	function valid(parameter) {
		if(!parameter.value || parameter.value === '') {
			return false;
		}
		return true;
	}
	
	function validText(parent_id , tag_id, color, content, flag, regExp) {
		const parent = document.getElementById(parent_id);
		const tag = document.getElementById(tag_id);
		
		if(flag) {
			if(!regExp.test(parent.value)) {
				tag.style.color = '#dc3545';
				tag.textContent = '입력 방식을 확인하고 다시 입력해주세요.';
				return;
			}
		}
		
		tag.style.color = color;
		parent.style.border = `1px solid \${color}`;
		tag.textContent = content;
		member[`\${parent_id}`] = parent.value;
	}
</script>
</body>
</html>