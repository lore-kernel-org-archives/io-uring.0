Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598556;
	b=A0NqW2agBO0DmSbzM8HfJfLi6pfzIjaTjdlzvmhm8IWn0fMloiIihZRtm9YLETujB26S
	 Gx8TJvvRyMBilMSowj3dT+K+JjNYbL/aAJpjkzNf8uM1RKoT4wxq8iokQzEmmCTPTWmAf
	 pFgv8dEcyJiNZxZPeBQ1QqAqixF6gTvOwJ5oGNbSB9Oj9XrpnLs3JREmqhwkS1kr60uXK
	 B6fRjmpejBKdZPi5U2aUKlIDFONyOA9ewe1SlLQSzaeLdg30mbPBjBCXT8pKCEdTVwnPu
	 3e72G6sWW0EPYNWffE6iOeNXRFtxKDFksfK7kzgSzshE/SO8bxD+0jmUW2pNqknaIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598556;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5P6wpN9BEXP5AEHZh5xuYc0ol5NaY7TrMQ992F4CLcs=;
	b=r8RImrT8SwGeZqWoHUdMdEH6MlG5EMocfMf9Mm+6XcFYSY0g8PnGLKE9RL41D9Y0iCTX
	 NqrHlsxSXrmijrg4nWMHBYinhgaC0V5LaiZdMVYAbfn4mwhYppCuyhhppT+S/4vECdQ33
	 V7mlBWwRx2cJnKzV4kdF14U9Tvm/fQII+rYRBklH1PjvqSNvSI8JQ6+ked3LLrQFPgDuk
	 jAwx7j+bX8uisK3pdXi6029dbC+TMCV36V+jhzbiiTo5nrZlyACjrx2dmRxrCdiLhshmU
	 EWJyIRqQXnRrEYXPV4PzpOta1edNBggTv435R1TT9m72V1pUOfk1HtHdrT4gj7E0ZnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XPWM0hyI;
	arc=none smtp.remote-ip=79.135.106.100
Received: from mail-106100.protonmail.ch (mail-106100.protonmail.ch [79.135.106.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5371606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 02:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5371606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XPWM0hyI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798598553; x=1798857753;
	bh=5P6wpN9BEXP5AEHZh5xuYc0ol5NaY7TrMQ992F4CLcs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XPWM0hyIh3At0gGjEycNO1AJTKQwnnvg4v5aFsDA9lbqfQmuCCHbqzyw22iaSzB4F
	 1hrEHLB+O6nx6SX+WbncTHsZsaGT2eaM2CmmyW8ZGNaz7rErM0YzU63T5lcl5IFkNR
	 GqWU7/DyeVBT42ySH8Ee9D7bSRMzG7Fv53AD5wNIQQ1+msm/SPplk9Xg73ZtX4xPgq
	 Fzv78+mfETS8Qja6pRwoXDQNEBQD2uMG9zzlGKcveMSUSDJiBHZVP+0aDJSivEazf5
	 c7mssuA7EXz3gmM1PMYbu1zkXcZgAjN844NZ51X5KFHk7zZhhQiaDSsUut2PCgwEFd
	 U2DNdOoZoi0qA==
Date: Wed, 30 Dec 2026 02:42:29 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: Re: [PATCH 2/2] io_uring: start a linked timeout when its request is queued for io-wq
Message-ID: <Jg34c128SgctNuvqq6mmpc5ydvvox7JnLDrt8m5MfE1llVZ5EvqJLN90ue69UZFdctcN93p9zmKXiTFMU0d1t41MxfjhxvSy1E42kJvsXi8=@a7snv.com>
In-Reply-To: <826392d9-4177-42aa-a69f-66f4ad815656@kernel.dk>
References: <20261230002112.556973-1-arsenova@a7snv.com> <20261230002112.556973-3-arsenova@a7snv.com> <826392d9-4177-42aa-a69f-66f4ad815656@kernel.dk>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 8c656742a953aa3f1776020315447de352734433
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

On Wednesday, December 30th, 2026 at AM 8:39, Jens Axboe <axboe@kernel.dk> =
wrote:

> And drop these. It's already clear that an LLM did all the work, we
> don't need specifics.

Will do.

Sorry about that. I'll take a closer look and rewrite it.

Yun
