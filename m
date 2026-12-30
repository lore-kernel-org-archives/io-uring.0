Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598284;
	b=nY7fOt6Z2BpvFdbw9CQqGECmDryKy0Nxnp+K7dV0v63AWsi732JP31d2CXpUYvIabxLP
	 RnjArK5aksGPty2cPipvXUKAY/YAIDh2cJ4fEMBH49nT4Ie/jDMQ+tHJfMFFVZOOjlBdC
	 coArlwSkXAilLzmldz1tMauQ8zYipcMvZurrf9dOhtt6XEHV+eqUCm8uGYLFNgxSeImG+
	 Pt/xxln+dnm9ltp8HSnDJRZpMBDZcGi2emsih8cxueykHgNvghhsEtmQiSGXCk95ZUeG0
	 oq8UkWdKXaiIYAJgjh2R7Xy1BMO1GwHPgMFxJYCp+YsAJFtp0CsrELx4b0dX6jWJTvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598284;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VGlYR0racOsQd91vdd7K2tptzcx2AIzsWL8Z1HQ7QwE=;
	b=Ea4+fZfYdM1uq3Sh91UH/yvaaRRbu2HD0pQC/n2y8nbZkxe0mxQ5f2fn0yAFPqd4UJ5Q
	 9JYI12mWbCiAiiznYyt97ZpL49mPpz8YJJStZYZ5GQT7Ktar5qe2QifqCy4DSTQ5FZ71A
	 SymlVrGeoTrtKgB617BhN4jDCvLGaAndJ3/oMwCqd+K08rfsCpR9VXleGJg5bXTLv2uZJ
	 Fpckde7SjzJN/fLCWtJLTN7b5eNc13AKqUCtdPzFYqNEWX8FtKbGOEFqDoxozjxssE9ue
	 d23uyX9jpPqLrBUm93z7u/yYd4BhGRglQ/e8vR99fgL+rVV8Z9/8O8nECPoHKAxL6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=ljVrMvvc;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A56B606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 02:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A56B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=ljVrMvvc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798598280; x=1798857480;
	bh=VGlYR0racOsQd91vdd7K2tptzcx2AIzsWL8Z1HQ7QwE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ljVrMvvcyqEb3Ouvtiq5VRKIkDBJTpcavIs9//eF1kJUBHwhlaP6zbz+E0zm4pork
	 9DYb/n89X/VlRN/vjxLUBJEXpItG+SWxWbCFRSoeEUe/62z4Nh6ZF5GPKXm5etW5go
	 t2wESPyfyvk5tTNuh4p0dwWEidzCW9vLrlvInbEajBapQW6O5P5ncPVWcOc9V0ixD0
	 zwo5igl8jRM7M0fmJRlyYJRAEyxmJM+8vNeLrV5hKfgbyNqYdMlSXWCqHnh3RxaFbD
	 sSuuPeE2kDpRcxhf3VJ01S4WPGrbcHfr2sefSQf5J06sFKUhSMsQqjh5PKTT1FLDbq
	 vqOseu/SSh/3g==
Date: Wed, 30 Dec 2026 02:37:55 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: Re: [PATCH 1/2] io_uring: keep the refcount if the last put completes a request
Message-ID: <-kWoNdUF5qmv4c6-TdhP6uIZWf7F4lJY6bzA-4yGj8EMq7UhH0ksh1FrmLXFk2wjQL25hJjOclugHbzSn5hfchOPl012xZbiSaM05yVwn5k=@a7snv.com>
In-Reply-To: <333ecec7-21a1-418c-918f-2e4e8c832795@kernel.dk>
References: <20261230002112.556973-1-arsenova@a7snv.com> <20261230002112.556973-2-arsenova@a7snv.com> <333ecec7-21a1-418c-918f-2e4e8c832795@kernel.dk>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: f66435a937c748a38ba16dbba48b16501dfc8915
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

On Wednesday, December 30th, 2026 at AM 8:38, Jens Axboe <axboe@kernel.dk> =
wrote:

> This is quite a bit of extra cost, and clankers generally don't seem to
> factor that in by default. Hence please guide your LLM and consider
> efficiency as well.

I agree, there's no reason for every request to pay for this.

I'll benchmark it.

Thanks,
Yun
