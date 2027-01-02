# yowu-wiki-plugin

어느 프로젝트에서 작업하든 요우데브위키(wiki.yowu.dev)에 글을 쓰는 플러그인. Wiki.js API를 쓰던 `yowu-wikijs-plugin`을 대신한다.

## 설치

```
/plugin install yowu-wiki-plugin@yowu-claude-marketplace
```

Node.js 24 이상, pnpm, GitHub SSH 키가 필요하다. API 토큰은 쓰지 않는다.

## 사용법

```
방금 해결한 문제를 위키에 정리해줘
위키에서 코루틴 재시도 글 찾아줘
위키의 git rebase 글에 충돌 해결 방법 추가해줘
이번 장애 해결 과정을 기술 블로그 글로 써줘. 화면도 캡처해서 넣어줘
```

처음 쓸 때 위키 저장소를 `~/.yowu-wiki/dev-wiki`에 내려받는다. 다른 폴더를 쓰려면 환경 변수 `YOWU_WIKI_DIR`로 지정한다.

위키 문서와 기술 블로그 글을 모두 쓴다. 필요한 화면은 직접 캡처하거나 사용자에게 요청한다.

작성 규칙은 플러그인에 없고 [위키 저장소](https://github.com/uyu423/dev-wiki)의 `docs/WRITING.md`와 `wiki-post` skill에 있다. 규칙을 바꿔도 플러그인을 다시 배포할 필요가 없다.
