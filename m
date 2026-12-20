Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768831;
	b=u9hC8vZLCr8XeIWN3A4xnZugM+Q9a2UbeyOq5wqPPZyiEkJi+jKkRq4tNK0rjZY2tY98
	 JdHCW9vDngd1wUN4/S58uVJEMsgcMoc4mh4q5mDnPrFq/FGY0KsDaS9/MhTBFA9Wosjzk
	 A+GVHcQBy7DFdYo8KOSRY9zc21fIWu3UPd6wgSFVwxDBCnla5tI4b3wH6Zk0OFsM3U4YK
	 omSfEl9c8VcVJJKLAesNKroQ+xTsd0gJmmxqvPPbGF1po1jWTRqFkUfFap9sJnlk491Ag
	 quuRysrak30mt/T6eiG+0X2RPGIujXFCr0oLtbOV/ygqe87U9+Na6tisl6zaaTHsfPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id;
	bh=/riDjKlX+lNNOyrmi66P3GH3ZsjylT05BievvUjo1l0=;
	b=KzU5eYE7uKrtX7u+E9nlV+1sudP6jbW+RplJbQxZVGt2SBDuFf5GDzfJXpjmqnj3z+3K
	 tt/ZYTdbKTmhC9Ix9qWGSee8ZrLUCxlR59WF/GftmUFQAqDNO11mazVJLn6wvsJls6gYB
	 d7EPmZcuaBci6WJAtW6HK6Yt0i2tyfjbcS+SKlLXnxdi0KSLwZH258/zSV3r/jf5UapVr
	 X7B9uSYUeQb24CVp1I464LWttHjLyOUQ4QdF8kPmX16TmMhV6JnQ4ISdZFxJMMzFtffg7
	 E01NgYIfJz7ur8FDsQqqUkOsBU/QSD7tPYAijdu4Y2jlFomNy4z/2wsSkdqhCiaCB8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4RLH8Zs;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFC5606A332
	for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 12:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFC5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4RLH8Zs
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so13942725ad.1
        for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 04:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768830; x=1798373630; darn=vger.kernel.org;
        h=message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/riDjKlX+lNNOyrmi66P3GH3ZsjylT05BievvUjo1l0=;
        b=o4RLH8Zs9SyOFSYAJF2F4IMh4+vuglYszmeqVnBtriDVEvEpUgemwJvcAaxs3vIRVB
         n3FYRYEEdlFtfUCt0Ow7iim2aTnU7z+JP7Y2se/uvbxV1+BG4qOUZYba6NZzrMmbZSpJ
         UYTMLrBms6yIWjrPZ0QCZ1ZK2jTAgH5q/geRUBVUuOtlQ9N8IDeXTNeIRzV2ALAFQJQM
         /OkXKU49d3ef0tuuGd39H9v2UGJ6lo6HRq9GJzg1RuIYnoVV/7JNlsayMfP5eet472gz
         QSDJ8wFSOVyHztbxIGVvzaOnxSdPh74kTTNAIAFw4nggf1MK4N9zY4cbIhjGCn9Js2V8
         /q8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768830; x=1798373630;
        h=message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/riDjKlX+lNNOyrmi66P3GH3ZsjylT05BievvUjo1l0=;
        b=FjvKq9DbEX2nSTOeOBi9VgJLEZCdVS13AF/y6D2+T1H8sau6/5VOJOBOuoHN8srlzw
         oi3BdZdHkV5U+KvTxo9gTVz2Bk6XTt50/IDoQ3cV0YTrzT8D5Bor2Tv1MqXtyc4XX4ux
         UDY6KTirBBrSXtxh+mMKQU1wwnLWd1/Gf4PVVAEle85wMfzDr6TXeImioKjo5cEm2G/j
         9kMjwrhc0B345MAQTjmlWA5jDdAYWkC8OcZ6hY7oMuL8f/h/98gwULM8yG+JRvLnDlZu
         dKf7c5OIEFlP+MzXkO6HkXeaj4yDd7GAqc24z1IpE8s8qtde6MH1yJqQlt3QYoPI8vFe
         c7jw==
X-Gm-Message-State: AB4q+uGaxrW3nOL/hlp47l4BQPOYi37E7H2aJqF40aTmD7GhqhpoPajD
	afK9vcnWXeULEhvWbo5A40O0QLLNLWgG9oRu2lVxejFD0E7eeRmmT4KLqiMYjiBa4i2zqE2d
X-Gm-Gg: AZFdTZehy2JOqEsip95D7pO5jW8WSXB0o1YdUFJpHdVTyOj6q+sCkii6Kki70GXV2m8
	C7n1+5/ERqcG8kOo0g9+szBOJ+Ui6Xx0tteD/G5DmfFAjtHygZh+RxDCgqWm29bkbDg0C0xR+Hm
	CGMKtt79Bb2lgcQTwuN0MijtZLivEJ1WmKSXE0pMMSNZ0jJldvrTg9JV0Hy3bQ/QUqnAiKjfIw8
	EPC24u+b74pwSQFkZpDIUqab5QvQr8KMgiZg8FAPeBTABCqvhZrq0FGLymPmlFiSCfwXal2F2Nb
	uBIt0Rggz5MP2wGqsFQGCb0AaJeAiHtrEUHTkji25yGWX0riJKlYCvZ/8PAaycIqUiaBvAuLRu+
	wZ3L0wzk7kykYLZ6oee8c/uHhNnzoLTueNXhd8B6QKkQ63w5XcaiaQ9idUGF1QztG8prMrJegBJ
	v1jZX5mwo9eEsh3p8lmwQLZMyRGFSkONsS3ZUp/fL27yvq5kDYFnnB+RlrfrV7qFh87B+v8gOF2
	HSCdDYfmpcIJVOACXBZ8v3YBafYDoeGIqrdTK2wbH/N0W8QAuymtO7C/+yueYI/7cHuaYYFBUI8
	O5aqTgeYHLT9Dowa/eLflApkyyu5vvJ+5UljX72ndR6ynb9I9uKPN+BTHRkpNVhcVymu0rvwTff
	ZFRnpn3UnCtMKFZa64l+r4V9J2o1yJyN7lxpyaCP8E908iReoUNq8XgCtHDzTfFCfGw8+
X-Received: by 2002:a17:902:d503:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f58d0ffa51mr34343545ad.51.1797768829587;
        Sun, 20 Dec 2026 04:13:49 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm24724275ad.35.2026.12.20.04.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:13:49 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>,
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
Subject: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context for
 send and BIND
Date: Sun, 20 Dec 2026 04:13:26 -0800
Message-Id: <179776880693.62062.447167484027149051@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list

Hi everyone,

Thanks to Jens for the feedback on v2.

This is v3 of the RFC. The cBPF admission filters expose a sockaddr
context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
filters cannot see.

v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
reusing the CONNECT layout. Review identified that omitted msg_name and
an explicit AF_UNSPEC sockaddr both produced an all-zero context, that
some protocols interpret the sockaddr family differently, and that SEND
and SEND_ZC also carry a destination via sqe->addr2/addr_len.

v2 added an extended sockaddr context with ADDR_PRESENT, but also looked
up the socket family to derive an effective family. That lookup ran at
submit time while the request file is assigned later at issue time, so
linked SQEs or fd replacement could make the filter and the operation
see different sockets. Protocol-specific family guesses could also fail
open, for example IPv6 UDP vs L2TPv6 AF_UNSPEC or dual-stack SCTP BIND.

v3 drops the socket lookup entirely. The context describes only what
the request supplied:

- family is the sockaddr family supplied by the user (zero-extended),
  not an inferred socket or protocol family;
- flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT and is set whenever
  addr_len > 0, including addr_len == 1;
- addr_len records the length of the sockaddr copy used by the request,
  at most 128 bytes;
- port and address are populated only for AF_INET (when addr_len covers
  sockaddr_in) and AF_INET6 (when addr_len covers the 24 bytes through
  sin6_addr), and are zero otherwise.

This keeps an explicit AF_UNSPEC destination distinct from an omitted
one. Because AF_UNSPEC can still carry an address that a protocol
interprets (for example IPv4 bind or L2TPv6 send), filters must reject
families and layouts they do not understand instead of treating zero
port/address as a wildcard or connected send. The UAPI comment documents
this; BIND has no valid address-less form, so filters should reject
requests with ADDR_PRESENT clear and still reject AF_UNSPEC/unknown
families when it is set.

The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
io_uring_bpf_ctx fields are unchanged.

Known limitations: non-INET families are family-only; AF_UNIX paths and
similar data are not exposed (unchanged from CONNECT). Because the
context describes only the request-supplied sockaddr, filters cannot
restrict SEND, SEND_ZC, SENDMSG, SENDMSG_ZC or BIND by the target
socket's actual family, type or protocol; SOCKET opcode filters can
restrict socket creation fields.

The changes were tested in QEMU with updated local liburing tests
covering SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND, including
explicit AF_UNSPEC handling and short/long addr_len boundaries. The
liburing patches are not included in this series.

AI assistance: an AI coding assistant was used to analyze the v1/v2 RFC
and the review feedback; the changes were modified and validated
manually.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (2):
      io_uring/net: add send sockaddr filter context
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h | 56 +++++++++++++++++++++++++++
 io_uring/net.c                           | 66 ++++++++++++++++++++++++++++++++
 io_uring/net.h                           | 12 ++++++
 io_uring/opdef.c                         | 10 +++++
 4 files changed, 144 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
