Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395477;
	b=f5FYHh6OwvtClcwgzlJe/Mde+slstUOJVWRdJG4Npww8/xMGLBq+Pd94I9rCwnCYpK4X
	 CrcR1PsGLgx/xFtaRNVnmzLFZhZFyfTUR2gP5LfWHp8jdKKsEOafegwnl3KUIU5Kbz3C4
	 UfKH4vWzY4BChjprqZJXzmh0m7R8fUhMp8HC0xUB0+LW1Y1B86iKhKcY+kMNGwPjSYNru
	 LvsktzfkLvjiTI6L0GRD1MBK77xQazGrEYJVDCF8rj/Yt241Fej922Y9DOiKbzGde8cG0
	 kIN8zOHI0g6CBcnrR2eOiCtiisbjnc7q1NYkVRZe/GlE0JVzDYvoorVvksmkcyoxteQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395477;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:
	 Message-Id:Content-Type:Mime-Version:Subject:Date:In-Reply-To:Cc:To:
	 References:X-Mailer:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=YTtqMVOncz2/+UuELyuFJHd3LhUO+VVRKd6cxSt5R+4=;
	b=AydlY7S2W9jHTALHA/faX+4/mI8Gny07t5H5OBjrtrnXWMPO1BT2faiE96ReeG22Yv4O
	 AKrrBM6GPdl5ZZN6r3rimYWyM8V8bWMGJLxJcps+lgN/kVpKGcp4ki6hCcnusWwXYbSbC
	 un87LrBmptlMySRQyO7hpiMvoCF9iySgr4/uY70Donsf3mBNrB0hwnmWUSdzhawL4ppHR
	 TabbLhApRDcrJG+JCzh6X0c8BSqZIgLEGS+/K/9Yxq4Qws6FjVBb/iyYeS8MkZgUjlDt4
	 8BpOLw9XjkBo6OmcyqUCbfsPUxz6SQjPr2Vgq48xz3lxu5Z25vaLquQF8o+bkWT04WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=EHTnQebk;
	arc=none smtp.remote-ip=57.103.72.251
Received: from outbound.ms.icloud.com (ms-2003j-snip4-11.eps.apple.com [57.103.72.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84432606A31F
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 18:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84432606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=EHTnQebk
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-20-percent-1 (Postfix) with ESMTPS id 686FD1800385;
	Sun, 27 Dec 2026 18:17:54 +0000 (UTC)
X-ICL-RepId: 01a2b8b9-31b1-7595-ae8e-45c05125ed37
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798395476; x=1829931476; bh=YTtqMVOncz2/+UuELyuFJHd3LhUO+VVRKd6cxSt5R+4=; h=From:Message-Id:Content-Type:Mime-Version:Subject:Date:To:x-icloud-hme; b=EHTnQebkB2HMIofpubRA8Cy/eYYRw1Ff/VIK9hRKuRIJcWp2eP1FJTCJR2lDFIPCSGz/+ssc2k9RznkIrSZM8y1HqrdwwHHxPW+N+IocT7KkDIg/gE/mcXdW4+cRdr7579segO+LygXBATFIRdW4xGh+jfC9PzMDOqFLKbjtWrSHtLi9/1NgdK2yrjtTLJFsdsVMUSfaDCVs0BgdYqtGNdcYKYprRsnaKzCThJcINKI15b/TmIKTPZdiz7qBctWEueWC71uDbWH5bLx1ECU/XVdrBzMv25gkMWxOGVXqLX9RH0PBnhK6pYSLd9A3ViZRaC/wtaG4Q2519jXTJ6AW6A==
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-20-percent-1 (Postfix) with ESMTPSA id 2A2D018000B5;
	Sun, 27 Dec 2026 18:17:53 +0000 (UTC)
From: dominik.a.frisch@icloud.com
Message-Id: <A2E5643E-00EF-4C60-8C9E-D1870813CFE8@icloud.com>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_F1AB0E88-6FDE-4E99-811E-FDD46DDD6E2B"
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] io_uring: start a linked timeout before a blocking io-wq
 attempt
Date: Sun, 27 Dec 2026 19:17:39 +0100
In-Reply-To: <20261227180629.76244-1-dominik.a.frisch@icloud.com>
Cc: io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Jens Axboe <axboe@kernel.dk>
References: <20261227180629.76244-1-dominik.a.frisch@icloud.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Authority-Info-Out: v=2.4 cv=dasVTnXe c=1 sm=1 tr=0 ts=6b315652
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=0kMCx4jyGeMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22
 a=_mclknXjrhVi08tC7Eh6:22 a=0mjm_WO4azzwxRMbV28A:9 a=CjuIK1q_8ugA:10
 a=kXPi0xigIeN_vvjdVbsA:9 a=JMNH9X61SiQA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfX6Y1Ee6LZ78vf
 XhS2sT3Dy+UGzn7qOv5GsOacK3GTVYgkW/4FnbCYAugYwJiWD7FsLMxY5B+CJyCQK+jhEY6p3U/
 maqEMhQ3MfkXpCtJtkjMO99vY67jPJM8pozc9LkqfRIaYMYP0/xx2BHeUMu+RWl80U/pb3W6uFd
 48DQl0MMvLiqtOWHgefXfhn1WNhMT42Jug1v4BLa3Iko239uODR0X6EWQsVplIHkfM6uuoTUdvx
 2rCiX8/0Q+bwWpLa0QYQPeK/vHgGEz9QMHwIPbWSl1P6X0bdVhY5HkaT4cDIgrR56GnCCNTVZu9
 sNnhoOnjl96rLF8LuKXDZXyTqIF9GuxfJz7+McCGWY2tziJJmUQa7b9g0G1A0A=
X-Proofpoint-GUID: fyMeXnX8ILpGslHNOXKJwlAWtp0DSVBq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MiBTYWx0ZWRfXy9JpDtssI/jE
 TgLV9QAU2KNNLTcNb/oABm6Of0yI1QOkOlN7wYLNyLGBKnutS4dHY72sCd4AWlI75q5xwcvVyGs
 kYV6e98QpYs9N1ClEy/0MPam9jl2KqA=
X-Proofpoint-ORIG-GUID: fyMeXnX8ILpGslHNOXKJwlAWtp0DSVBq
X-JNJ: AAAAAAAB+uapkSP/EM1dlSOFwqqP4iDrKmsSM4OwB0UKP1WogTGaHC3tFjw0uB6HrBoXWG
 W5RT4CVd7igzI6tgmkfBPsZqr7iporC2MAzc/r1ZmFQKtvq62SPL5S14HU537casjSaCUW
 IbH4QRskW3CXmvmX+Zn86U9RlEnDd6MqDSRjp11ZU1bUBSbLdVkgwL/zm74IWZEx/xnAEw
 0Et89M+eUk1bkfC0Q+LT+J1Eo5dp2kx+dZ89cHxeQ/kxmT28VNoGedq3eSjMBwRWT2Te/Y
 5VIYRCeiwDq12wwupeZdMxMLx2jCW4zFJHc2SuoT4yyCoRryXOOHV19N050cwn7CYu+NF8
 OHb5sBLe+kv6wNCDeJVH8lh4BvFVXNQeADqKtT1MuTDvYJ9sWG8TFogbwnHWGoaw1DQX/d
 NMpwhl21u1j87hxhWe05N50YXggC0LU7/ltb9jtnOSmcOfucuOf4NfyIBab6zJeLx6UeAU
 mFKM8SrsM7nPxsP0a+rD1q8lu5qz6bkSM+ef9PtOWUWH8m8Kk4uY3gU2zMkOnwBrRsMWvC
 QHmYORaggD2sHpQogaxnB/Nq//BGyOPYuFewxxv/bcFfF9+Hr6eiK6AdukIu4Xv4a2U6aP
 4ElgkOISeAaGJWGzRL+Lr8MuN/ZdhmKYJGbEsTj0u1XlOGqwzqi1iBk+vRC0ZeKrIdgqDj
 VoOZ5QwKjuu3Bu7cOR2mKmL1x4dTXXhtS/Bz52X/yznDXNPzBZzQO7hkRJMt6LgMfHXbsd
 uB/KjY0uuGccBs9W9uJ/yVlwcca6X1SQ0uz4Lc/5OR5GYTWCfTpf/uVWTjGjjFJ2MoA56j
 u3uckeVQzoJlAWxXaaXq7+xarxM4cgh4JeAOcLXYv4Bm1u+pCpdBCN3GBWddjYMZVOOyfc
 HpzdZPmLHqnwiqXDbKcS4bfGQ66VsVgVXMZs7/4w9AMS1IS81f4ZuSjGV4LONcf+rdTeGd
 m5mcZqLHGSj1hANiRiLgG325RN9F7lurKsFjj0KI1Rk3f7hpbFoLNs6LfmZOABP432Z6aI
 Dtd5WrUFSCulS0VjkikX/Z6wf0BCij055ajcd9dgXicfmw08eHC2/yle837yoXqkVo0pfY
 mD/HPGhIL+lX7X3ZPzWdA+7oCIL5GMKj/X93MqJZP6JHB2WbxFJathW1PEthQL0ySz02FU
 oZGLsiJxUWQOVtLOdgYLsB3tbnyEzMShewT+sKfmQaJm2eSCtVEw40sKBdMg==


--Apple-Mail=_F1AB0E88-6FDE-4E99-811E-FDD46DDD6E2B
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

The test program is attached:

      gcc -O2 -Wall link-timeout.c -o link-timeout
      ./link-timeout

It links a 100 ms timeout to a splice from an empty pipe. Without the
patch it prints "BUG: no completion" after 2 seconds, with the patch both
requests complete after about 100 ms.

--Apple-Mail=_F1AB0E88-6FDE-4E99-811E-FDD46DDD6E2B
Content-Disposition: attachment;
	filename=link-timeout.c
Content-Type: application/octet-stream;
	x-unix-mode=0644;
	name="link-timeout.c"
Content-Transfer-Encoding: 7bit

// A linked timeout after a splice that always runs in an io-wq worker.
// Build: gcc -O2 -Wall link-timeout.c -o link-timeout
// Expected: the 100 ms timeout cancels the splice (splice -ECANCELED or
// -EINTR, timeout -ETIME). Observed: neither completes within 2 s.
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/io_uring.h>
#include <linux/time_types.h>
#include <poll.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <time.h>
#include <unistd.h>

static void die(const char *what) { perror(what); exit(2); }

static long now_ms(void)
{
	struct timespec t;
	clock_gettime(CLOCK_MONOTONIC, &t);
	return t.tv_sec * 1000 + t.tv_nsec / 1000000;
}

int main(void)
{
	struct io_uring_params p = {0};
	int ring = syscall(SYS_io_uring_setup, 4, &p), a[2], b[2], seen = 0;
	if (ring < 0 || pipe(a) || pipe(b)) die("setup");
	size_t len = p.sq_off.array + p.sq_entries * 4;
	size_t cql = p.cq_off.cqes + p.cq_entries * sizeof(struct io_uring_cqe);
	char *q = mmap(0, len > cql ? len : cql, PROT_READ | PROT_WRITE, MAP_SHARED, ring, IORING_OFF_SQ_RING);
	struct io_uring_sqe *s = mmap(0, p.sq_entries * sizeof *s, PROT_READ | PROT_WRITE, MAP_SHARED, ring, IORING_OFF_SQES);
	if (q == MAP_FAILED || s == MAP_FAILED) die("mmap");
	struct __kernel_timespec ts = { .tv_nsec = 100 * 1000 * 1000 };
	memset(s, 0, 2 * sizeof *s);
	s[0].opcode = IORING_OP_SPLICE;
	s[0].flags = IOSQE_IO_LINK;
	s[0].splice_fd_in = a[0];	/* empty pipe, writer open: blocks */
	s[0].splice_off_in = -1;
	s[0].fd = b[1];
	s[0].off = -1;
	s[0].len = 1;
	s[0].user_data = 1;
	s[1].opcode = IORING_OP_LINK_TIMEOUT;
	s[1].fd = -1;
	s[1].addr = (unsigned long)&ts;
	s[1].len = 1;
	s[1].user_data = 2;
	unsigned *arr = (void *)(q + p.sq_off.array);
	arr[0] = 0; arr[1] = 1;
	__atomic_store_n((unsigned *)(q + p.sq_off.tail), 2, __ATOMIC_RELEASE);
	long start = now_ms();
	if (syscall(SYS_io_uring_enter, ring, 2, 0, 0, 0, 0) != 2) die("enter");
	unsigned head = 0, *tail = (void *)(q + p.cq_off.tail);
	struct io_uring_cqe *c = (void *)(q + p.cq_off.cqes);
	while (seen < 2 && now_ms() - start < 2000) {
		struct pollfd f = { ring, POLLIN, 0 };
		poll(&f, 1, 50);
		while (head != __atomic_load_n(tail, __ATOMIC_ACQUIRE)) {
			struct io_uring_cqe *e = &c[head++ & (p.cq_entries - 1)];
			printf("%s: %d (%s) after %ld ms\n", e->user_data == 1 ? "splice" : "timeout",
			       e->res, strerror(-e->res), now_ms() - start);
			seen++;
		}
		__atomic_store_n((unsigned *)(q + p.cq_off.head), head, __ATOMIC_RELEASE);
	}
	printf(seen == 2 ? "OK: the timeout held\n" : "BUG: no completion %ld ms after a 100 ms timeout\n", now_ms() - start);
	fflush(stdout);
	_exit(seen != 2);
}

--Apple-Mail=_F1AB0E88-6FDE-4E99-811E-FDD46DDD6E2B--
