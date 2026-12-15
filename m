Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332702;
	b=RjwcwFJ0QWrqPtD/s3DoZzUWa5N3Kkt1G1yl7pCX4QDfed6tFXrw/bWkIXQkKAJBEOqj
	 6vx5xpedwWG9AtMdJFadvG0IoiKMTmF84uw7srKhwYI0EnP8FsPpBdwttZm3ohbsc9IZM
	 hPPH2QuW3BsM5KyRCrnLHr/2+8jjqFKERNKPUgx1d3ZLOK9Lg55pURPWZf83GDViLHQTh
	 tXVoRKzko82sllfL9t1NGueENzolH6CxkBUA9OyTvScjmHgyPuLu5s49/2LJLe46XTFwf
	 FJOYIr/ucic1nm+jP4i84efZDYffNH/D/B6EOSoxzI6wfepCISplBYbvJ9WOp+t18Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
	b=PKh9ivAYLDBCCf9ceLt1hVyfIfsxK2K87VsnTVx7LpoG6DTRb9DP1jVtmOz9xO3c6RNV
	 QDKFYM/0eRFEPnSEYMl0QJK9vc+wWpwfpNKeVaMYNFP9XXVGonRfWy0DFEwy9Dq9XaiQ2
	 o7CSV9jnp3GhG7hBwWxeh8Fb74GerOA9gZ03udwmA+XJSk6+iTwtq2uQWnbVBB1+F3RF9
	 9YiB25/vf300jnWcHpV5IOjeVEgkqpcF5pR+Q2kk+D0LbJjcoYrSW4LQT09WxsL3C1x/j
	 X1YyThL4TaZgBjVkFAMy79IzpAC1SF85mTvobcrSq7/YvJozEO+3/OytlHT0BqOZJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YevAFfqY;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784E8606A32F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 11:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YevAFfqY
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-386e226acaaso67746eec.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332701; x=1797937501; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
        b=YevAFfqYNLEBjOcK4YvydpvkuoYh50DaroVZIT4VcMsdHVVilI/PhpZA2d+QozSb1l
         nvRwvuInrDBIiFn73DC2tWUU9Y63Ty0cCpDkKWjVxT6ElIAKaR+VQQs9J32bAOgUV3a4
         ZOEJLX1BTQjbMtvvNkJ6urPuOaAdEK4z3Ch2k6DA8DVn1TQt4DHNIj38VpY3ggPB7xVd
         rONTWJalWohz+3t/zLH7zHynNt9TuyN2JKGhEwZyan+zpt3YBxHrFqxn6euVOJYkG0Qx
         GThHorOK1IEWW+cz+GZEx6vrf+BFPFeyAeBEBjTpK1nAuVVvS0qv66jmFIgHOIjuw7dS
         pvqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332701; x=1797937501;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
        b=ZIiAUr+2pukMTKFwcHkl19m9OrjF6QkN4avVOteMFYBYv5L+SVhsCyxL+KV/NqWWA5
         CIKHT1AmeG2e2KNJftjY62dfHACKVn9mzoP7EYhnhmY7muNsumMdbZNBaibaxIrXlqnH
         k9jfWYtfDU3LDLGs6r/MUNstBxj3wz9Sbi6hwyNsa7fp7IK3ETdoyliCRKmiBiH234AJ
         qIhT+DlwLaLsg8rJGRq1s1CruISB/CFifW2PLSmaF25InNyOKOGXRi/giuFTJH8gr6in
         pJhiaEXSXWjibQeHd8QcVlVo8Ym+bliQqHOwQBScQEsdgWA0Z1Pu1OpYeYdgHF9gs4ds
         UFQQ==
X-Gm-Message-State: AB4q+uHWR+mwxD+J13yo3dXazvrK6PKUxhxiymLzkhO68HspDoFqSRbg
	FmbfDCAf+/c2SRJFdD8e1Lek3vh6boT2PlDUiknvunujFTIPGsMpsijMOsxQLqNPkGLcknQBGuU
	=
X-Gm-Gg: AZFdTZfhmuYKHhHAPBnyXvIFgU2HrWZoCQZxD2BKgn4oBQe23X44+HCufMnUeUQITyr
	7LFxomSLtMT8GfVrshVoNSJC4QKclGiesP3tqRHMdg/YKdqkS+/bAjtIPUmOUdwLSd5BQMqrhrO
	qCE2C2bMktxmzeoYAwZ7dP0619IHzGuiTP3W1g0MdgUbjiZP4s8Hn+3biPL10uNMcz1tSE5qeZF
	glSJZuwD+Y+klcVpEXz5/M0d1lz9MudK+kWQ98/32lTth7J94i6Sn+FXY4rmj6wpdeLYpiDlHdZ
	xvwXUKwFhSML4ZtkaTH4ZkXD7rqRPVVom6d9HZPZq3DagHXtPTfZGsrFR/UTEwKwnMHk9SfZL0G
	iPnv5mh0GnINetHvcggNflEeFNpDi76gBTjeJc1aAXY5qded3cZP16aSoAPozgccVcd0N1ApKBh
	vJUKvuHUC/l+dU7pOpbHWRtLCQ9M3dgsMa8gq1X+XcosgMGkeF2PtLQ7kPFxzWjt7Sywcr0NBlh
	Wd9+gR8R4nFoN5p2zZZJUU1udaYx5PPtjAaQvKb3PpbVCB6RTxhxY8e+r+VRo/bpJJbKBNnevLI
	fZ1lofMJiqSZrhYizLWpSGtfZgYXbV/WgdcKvJHwuVtESsv9ThEitINtEXvMqMGH0EeGaPxCjcf
	9iQzwchhd6g==
X-Received: by 2002:a05:7023:a4c:b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1b62693a184mr6752523c88.29.1797332701361;
        Tue, 15 Dec 2026 03:05:01 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:00 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Subject: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context for
 SENDMSG and BIND
Date: Tue, 15 Dec 2026 03:03:55 -0800
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2YUkRAVvUhCPUryJB5Ns4gqmk
 m1FKP13Uz3Oe8xMIFSYBHbNBIXeLNznCnrVgL/fciLkUBmMMhtttEVnkXscC+eEQjk8JaHjHFC
 Z6KNdq61zBFV/FYr8+aUv0B3aZTvtz+0Rrv9XRvcgPyx1mOcv65SAW4oAAAA=
X-Change-ID: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Hi,

This is an RFC. The cBPF admission filters currently expose a sockaddr
context for CONNECT and open_how for OPENAT/OPENAT2, plus socket
creation fields for SOCKET. Two opcodes that carry a sockaddr are still
invisible to filters: SENDMSG/SENDMSG_ZC can pass a destination via
msg_name, and BIND passes the local address.

That means a policy that constrains CONNECT destinations can be bypassed
by using SENDMSG on an unconnected socket, and BIND cannot be filtered
by local address at all. The RFC patches extend the existing filter
context to those opcodes.

Design points I'd like feedback on:

1. Reuse the CONNECT sockaddr layout via a shared
   struct io_uring_bpf_sockaddr and add sendmsg/bind union members. The
   layout and size of struct io_uring_bpf_ctx are unchanged. Is this
   UAPI shape acceptable?
2. SENDMSG with no msg_name leaves the context zeroed, since the
   destination is the socket's already connected peer and is not part of
   the request. Is that the behavior you'd expect from a filter?
3. Should BIND be part of this series, or kept separate?
4. Longer term, is extending per-opcode context the right direction, or
   would you prefer a different model for opcodes whose arguments cannot
   be safely or sufficiently exposed (e.g., paths, uring_cmd)?

Known limitation: like CONNECT today, non-INET families are family-only;
AF_UNIX paths and similar data are not exposed.

The patches are RFC/POC and not intended for merge as-is. I have
liburing tests prototyped (SENDMSG destination allowed/denied, no
msg_name, SENDMSG_ZC denial, BIND explicit port vs port 0) that ran
against a patched 7.4-rc5 kernel in QEMU. I will post them with the
formal series once the direction is agreed.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (3):
      io_uring/net: add shared sockaddr filter context
      io_uring/net: allow filtering on SENDMSG destination
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h | 41 +++++++++++++--------
 io_uring/net.c                           | 61 +++++++++++++++++++++++---------
 io_uring/net.h                           | 12 +++++++
 io_uring/opdef.c                         |  6 ++++
 4 files changed, 90 insertions(+), 30 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe

Best regards,
--  
Zixin Wang <w1355457260@gmail.com>

