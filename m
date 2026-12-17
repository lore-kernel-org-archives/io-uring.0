Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523367;
	b=BDu7D/ZwGRUzEqdIy6sPmDxh9+BAyNppdo9yQM5kQcXCmKkCUlp/Zpc5tcerCbcW/XbK
	 p9H27TiSIqlwaOFUBq/lgeC9rs7ESvKuUCP8B1jQCqvLtuy8VArK/EW6d2QwW1xMmo2ku
	 nop+njyNy+0/1cj90aWwmhPoHKMFei5GblEgMMfiMhN0+TQwrkEGqSsSmHByvDhpbRFhp
	 2nrdvZIr4pFPUfKk9dSZ9v+p30mS+UADbt7n/y+WN39rMPrzzBFRC34eKf9lxl1idQ2X/
	 eiAxql4sD6gjYZRf3Cfx4fJsZEESgY4L+Vt1zQDejhjUZoS75oelTxJHevsapBAFQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523367;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MavfTNO58ksvDoqexzQntQIoZ9zWXn5CDmQBwWNLmco=;
	b=00mMMa0QVXgVZ5J3rEyIkLeRKMCOa9+s0c9+2iXCfGbYj7uf1Vnm3Y2GOZOMOswt2t5f
	 el1ftT72vV4pWe8AVECAbNSJLk5c1BEtEAdMCcyFWAcoJ9X92h06kCxW4cyC6p2ioeWqz
	 RbMU917melix2cMMifp6bY5py9gq8ShrUpqs0NWMtet/gnBUK9fh9W3sc5qyAXxP3jWu6
	 M3ESI7XCmM0hInOh6ruAloVAjU0mytj7GhfVSq6V98QQ67QZW+xcWaQ/HC5VRj8M/MAYN
	 nHFf5vAZdwcyVafWH8zgMairzurpMoPBkEm1FvwkA3lUsKR6rq8oRerLQFWlSSb98ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=KZNnxr3i;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="s1W6o/uJ";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BBC606A68A
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 16:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BBC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=KZNnxr3i;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=s1W6o/uJ
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.stl.internal (Postfix) with ESMTP id A9A581300579
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 11:02:46 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 17 Dec 2026 11:02:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797523366; x=1797526966; bh=MavfTNO58k
	svDoqexzQntQIoZ9zWXn5CDmQBwWNLmco=; b=KZNnxr3iSEyb1/H7O7EDzivHgJ
	R6rqfyhRbaxOiRE62BkpDyIBDK8kJnodU0Jte+Xqty9sSeUPZp8vxI0/kyWeVJ2O
	MBs28f5Y5Be8LYfJyWKgGrT9+d/e7+ZL96WuQeKJ0fLtJaOvsOESU4Yg/5bvQ99O
	uMGFtyBwRF2aw3fHtDWTgNKKMDH4uli6Z/gsCIZx8JZ4fdaxE8c1ni2qPEmkS4wJ
	ZSdf3lnkysO/kfr0PG3bBk5zlrijau+XfZ+K3KIGt0PDJ10JpjAIcnjzv9ArY2Rc
	IGEaePPVjO0acjoMyvXcNCjp5Fcw/diTcEmuEdCharQAp8Gb+ZnFYuQP9L7w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797523366; x=1797526966; bh=MavfTNO58ksvDoqexzQntQIoZ9zWXn5CDmQ
	BwWNLmco=; b=s1W6o/uJSCCAnF/130r+fHit2d3x0V8yg5mZ1QIunlovIsQjpko
	9z1a2hpoXjwpZFg/cHkpuSLA9kRPkXIXnoDNThQKuzLGThp2BMSRMB1mOkiww5QQ
	YwgHGiL2HtA0MhKhwrsa07IKYTBiEk/KToX1pFmt1zOYXhQCJQiadkLu9Tie9P+q
	G2sNtPA+5ytXeVOjsKvaGLVJprOpbwjczJigfJoLW5fevW+3JipJJJPKowDT7LCk
	uhxbHe5Xq6DwUcWOvoDTObm2PHl9ZQq45QvDi7qjehBdkKi0EmVDSV8QSmBLvhq0
	mpKm1eWlfWwN4PaUC1ZlZaeJluO5DPH06NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797523366; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGlvLXVyaW5nQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:E2AkUQi1CXZM1+1EJeTU4eQjAN6ncMK+F5uXqDWvQTrpH33
	fBry8zFg72Eo3UQUD93kjifiNUZGk1DpaARyirNI+k6n6PPsbwVqNFfmLAWLsX3V
	agS2acaS4nsERMO4v1Nqhx9wLOKy15wkbFQ3mU429LlTkyykkBcDjdOMEpM7lt7L
	IIbfCO7wH1TuVWdqn3qxE7IOQZiQcDvEMdWILpIAHNtJHzlmWHh0vDW++4orfaw4
	nkwD/iQTmNcjY7if9oPRhRMsmcEWxiO5joaJ+Cj/IpSSUYY5oUFs9N+98vj40Nmd
	sJhBCBaRsMYRFBuMgPLfw/Li3WQ/ekdvJSvnK5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VnAepdeJN5hf88oErIfZmilgVVHulh/iBPB6l+fyaU4=:jz0mtA0PHkSnVyHYBuidZWMAVEccSTw4wlETPvXjAOg=;
X-ME-Sender: <xms:pQcka__2Vg-Lq5BFm1msxZ11xkJvfLWRT3ygtzgAe-qMv3nBlu-tNw>
    <xme:pQcka5hSJFiHsMXVViJMBuyNBIwUVrqSKT7fPULfVtJnldsWX9m7Yx7C_Dlz_0LzA
    cXHJWj3YO1VSb3s6eohtczG3fXGiUTrMczjrCNpU6tg9qnNfnUt_Em4>
X-ME-Received: <xmr:pQcka3fwDMuZGLBcY8CUa_93Dwe0hyLCrvRsDWIq3edlZVAkpJJUh28eezc55JOhFuUg7ZnT>
X-ME-Proxy-Cause: dmFkZTGF11WRzbigodObm+1oYhS4pjCjejnoDCgGIs++vktwtfKiLyIZcZm/IhlzIV4mhi
    qmUIdpICXVJZ2ucGX2i8v2zgADK2npIvu6IWQN4zefSZtXBfeq/bPRGh8f5XI99tXxta7O
    hQLeDqj+/sJmUL/AjKIAF/lT5lWuWy183SGJ0obQVtlxNeX/+3FiyzlJ1t5NxEtCOEDlDT
    +igQS5zOsYd7mWlzJqKyHoOOrlFKA9qhYrL89YdPFZ0n8dPphTVigSZuwkq4Pe1UCeTCoe
    yKfZgyTz2Cs6Mn/xPRwTd7RSamoqcZGUhG/53OKkBrRpCuQOBPGAa+A+7xPE41l1op+fLE
    ZcoqmSq71rySQlgDbg/XcnH/skLufHal7BB1EErWGfr4jb9DQOi7eI7xSNWR4daGu83fWx
    aF9mnLrL+unfZ64XkY/CwT/sbbrnGsALFxm59h/fkfSSGcHyNj7Jw0CZgkm6/2qSlsy0sA
    1HVMGmVQJyC6AEwqMDZYwCB9R4JvRg6bR2XWrPlYhZOnxEwIzkDa9Q1KJI4Lvf4jJNfrY6
    AnW9Yrs/VQxu3KU9PrVy229oDFy90xhrisbyJN2q3QePJaTDtyH/f8oASQX3XTvI1bI+GW
    w6wy0e6kz9aNzbkIFC3Ar9++LRXLhkSLb3//q9FV3wGlG8J5SdviKXzylbOw
X-ME-Proxy: <xmx:pQcka4qa10Jq1VilD5VTlHFoYX8aJmdyNZby79QJb5ejXksqeUxOAg>
    <xmx:pQcka0Dcx9VlReNDYCdexBgUX0r0kWGsB9-wUXu9I3KBjlGHRk6-Ow>
    <xmx:pQcka9YtJzxoGblL5A3LFN8_dhFv5l9qAz8bhD9Vkd0zjq61PdMUnw>
    <xmx:pQcka_5aN0he7iZV9V1VY-rmF12Fq9J8688tm4C7idsQMdRpUtdYcg>
    <xmx:pQcka2QJ2t0w7ZcbIFE6tW0KfbNTt_enS2CaFSF1YLGU-Ox8Q0iYj9Ua>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 11:02:45 -0500 (EST)
Date: Thu, 17 Dec 2026 11:02:44 -0500
From: Josef Bacik <josef@bacik.io>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
	juanlu@fastmail.com
Subject: Re: [PATCH 07/10] io_uring/cancel: cancel and wait for all requests
 on process exit
Message-ID: <1797523181.64276328b089fe67@bacik.io>
References: <20260911154811.646705-1-axboe@kernel.dk>
 <20260911154811.646705-8-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260911154811.646705-8-axboe@kernel.dk>

On Fri, Sep 11, 2026 at 09:45:31AM -0600, Jens Axboe wrote:
> If the whole thread group is exiting, no thread is left to reap
> completions or care about those requests. For this case, tear everything
> down. This is basically what exec does today.

This loses data.  If a program queues direct writes to a file and exits without
waiting for them, the ones that no worker has started yet get canceled now.  The
same happens if it gets killed.  The test below queues 64 writes and exits.  On
7.3.9 all of them get to the disk, on mainline it's 0 or 1.

The exit can also hang.  If a program serves a FUSE mount and reads from it with
io_uring you can't kill it anymore, because the exit waits for a read that only
the program could answer.  And if threads that share an IOPOLL ring exit with I/O
running, the exit can miss the last completion.  I get that in 48 of 146 tries.

Thanks,

Josef

/*
 * Writes that are still queued when a program exits.
 * Build it with -luring, and run it as ./exit-writes FILE, on a file system
 * that does O_DIRECT.
 */
#define _GNU_SOURCE
#include <fcntl.h>
#include <liburing.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>

#define NR	64
#define SZ	4096

int main(int argc, char **argv)
{
	int fd = open(argv[1], O_RDWR | O_CREAT | O_TRUNC | O_DIRECT, 0600);
	struct io_uring ring;
	int done = 0;
	char *buf;

	if (fd < 0 || posix_memalign((void **)&buf, SZ, NR * SZ))
		return 1;
	if (!fork()) {
		memset(buf, 'x', NR * SZ);
		if (io_uring_queue_init(NR, &ring, 0))
			_exit(1);
		for (int i = 0; i < NR; i++)
			io_uring_prep_write(io_uring_get_sqe(&ring), fd,
					    buf + i * SZ, SZ, i * SZ);
		io_uring_submit(&ring);
		_exit(0);
	}
	wait(NULL);
	sleep(1);
	memset(buf, 0, NR * SZ);
	for (int i = 0; i < NR; i++)
		done += pread(fd, buf, SZ, i * SZ) == SZ && buf[0] == 'x';
	printf("%d of %d written\n", done, NR);
	return done != NR;
}
