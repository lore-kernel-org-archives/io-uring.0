Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590087;
	b=uh7V4ql29QHz0IY4CTgmJyQCaH6hylh5Sc73VkovsfHmlR+6+LsB4K9JqALTokfot6yv
	 KKtX8sw5FcM34uo/JIUt1uxd4lbIl4uAs9X+KhvMBmdNmb9hIprdTSfV4ETuOrmoe29qu
	 AMjsL5qY4cY8kfjMzREi1Re4QUIZP+hc1oG4yHMrg96iU5LUAwjPQ0vrtCcJISTKb8ssR
	 Xdkn508XOX9RvIfJ7CwIbuhk+egTh44+pK/A4xp9t/cG9v4XTqzvMJExZbT2CoJejwp47
	 F9BjaDJzH5yP/2haEmsEhsisqCZaaggJCHK4ntO8a+J38N/6jdL0P9qnTWRfv44y8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590087;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q9NRCkTlT3eLH/QbDpBKifGTHzcDafGKsHAV5IerhGE=;
	b=KYKzuqmitjOw/mvq85z5FTlmowh4Yx7C73sUzoRhEMTEJ24OJ/GReIXLNU+AzRT5LX98
	 U1JInikcOdDkgThdTA/A2RdrNeEw/aSIKL82TGa+KowoEOGf2QIQ4UsuFyJRuMDb8CLIS
	 puGZI9IpNg5tNU87YKBYGPbGzwbmkX/plX8c50Om31VLnzGfp/JurGERhkWrroYjPadar
	 3yvKB8IuxWGd0VFNWf4+dGbcnyqvRdME3hfONrqcfMHXAlRU0RwV79fD2ujNvIuiAJ2vM
	 sXy7AjswvhIJWXUQnDcQdH0h1VnceWB6sZTLIh34uzc9GQgdGsg+lWUL8oRd+M0piFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=LLHS+W0t;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FBC606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 00:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=LLHS+W0t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798590083; x=1798849283;
	bh=Q9NRCkTlT3eLH/QbDpBKifGTHzcDafGKsHAV5IerhGE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=LLHS+W0t0s8SZluVOOxh4pdyFWndxzb317LNBl9WrHFohO07zHyW69uNzwz7KsvxJ
	 X/KQWKgh26l4eWeRItvRj2H4zwKEch39U9InvHEJZCI1vJuVy2jltCFgfCXFDGZ0IY
	 iO2PQjOGeMvi7ouluLVvtl5njfQnbGOqXxKh3aWbBrAjmnSYJVGdaoIBJJqAAGCquC
	 Lp7en8ZT+bj0n7xx74YsqlQqaX4MWL80p/v4FGpJoeK+ZYddzdxfB/SNIbF4n1TD8A
	 gyZpyoLFIKJdx3ofWhpgmxYMXtNWS3BQ2QKsHTYj+fXYygjek3NO0mumtXt3L6EBi7
	 jCIfExYArelhA==
Date: Wed, 30 Dec 2026 00:21:17 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: [PATCH 0/2] io_uring: two fixes for linked timeouts in io-wq
Message-ID: <20261230002112.556973-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: e8e5d3ab5edb103d5b836902b831cdc4664ecd41
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Patch 2 is for the case that I've mentioned in [1]: a request waits for an
io-wq worker, and its linked timeout isn't started. While testing it, I
ran into a WARN that any user can trigger, also without the patch. That's
fixed by patch 1.

Tested in QEMU (x86-64) on io_uring-7.5 (7608734c1361), with lockdep, with
and without KASAN: requests that wait because all workers are busy, because
of another write to the same file, or because a worker has queued them,
random links with random timeouts, and processes that get killed meanwhile.
liburing's tests have the same failures with and without the patches:
read-mshot-fuse, zcrx, and now and then iowait.

The bugs were found with the help of Claude Code, an AI coding tool. It has
also written the patches, the tests and most of this text.

[1] https://lore.kernel.org/io-uring/G_fvuCd1pycFa9BlcsKOxMcWxOYdYixJi4-gkN=
xJELjIgOEJPkSqA0lUCOIbh9u3z4wilkCLoZa4koQFKNCwAWN-_Y5xPcgjf4TvGXLCgSw=3D@a7=
snv.com/

Yun Wang (2):
  io_uring: keep the refcount if the last put completes a request
  io_uring: start a linked timeout when its request is queued for io-wq

 io_uring/io-wq.c    |  2 +-
 io_uring/io_uring.c | 28 +++++++++++++++++++++++++---
 io_uring/io_uring.h |  1 +
 3 files changed, 27 insertions(+), 4 deletions(-)


base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
--=20
2.98.0


