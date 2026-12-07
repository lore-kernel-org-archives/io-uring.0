Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681689;
	b=HrzOuQCsHpiJsALfd0sODuWdaFYY1LITnIF+kvC+8r1OsmQH0o+UzzuYeNzHTM4oyGEX
	 VoAQaGAox/qP/jPinqvvnC38dNCuNhCAPjmA7pTIzGc/FszRLjotF9Q+YPv+w8yYgkQxh
	 vk6aLSf2EpmGBssxWDu8oTuEM5088foTBLnBXz1/RX6NfukenvmC6ctbNuZbxgm7Cd7Ct
	 2KN/qSanz0gbTNfZIuhZdpQRAU7ZXHmvYyj+VZMrSDlhbmcsqj7hMQfxhaCBDb9wlUFrf
	 QB70tU8I42VPj6g2sHgUKLE/wfoN+vXAd4yTxHtwfwvS8zYTsFxd/SxxjIF6vv2Lerg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xwSTEdiN56k8nH7875+RJ2EEQiGgAoZfy4aYD3vB2fg=;
	b=v4dO9E0oWV/sazxJmkwdZjg/sP7CrHJogmFQAaNKBIgUPW6zMgBnJ/Hwme7Otgu4zJgH
	 +N76d4cyErZofF7h9wstifaaQQRL1nmAzVTpZCrl/Iv0TE1eqgPFlKmUqlqErsAiAn3sV
	 1zXJAflEZ+OVnjL7xixDEo5VGyVd1ZZmgcTW+wkmVcKxB6GwZ85GzhCtOhJMLjYFD0jEE
	 LAepjCP8zyO9TZVKJCkM003FQHANeruT+rQ2sGBuOq3jMuq7+SIlHl/IAaTpOFyxrZtSw
	 Zo0YoOlijYMDEGAxlkItnTsFlRv3ej8K/H2onpyX7YaAwEyXJPMdspwad6pH28iZJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a1N4lyKW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8418606A32F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 22:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8418606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a1N4lyKW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387504e1934so4177791eec.1
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 14:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681688; x=1797286488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xwSTEdiN56k8nH7875+RJ2EEQiGgAoZfy4aYD3vB2fg=;
        b=a1N4lyKWlo3pFwabWfM9E6AaYZNMX9BqkKxXpJmVyuyvaWj9D7OdlrS+IigxbylqMF
         M9HGpUbstl7w9ixmvZKAykddrhdXmYpFIkrOz1j+Oh4rSxuVT3eS23B4SPYQc6wwggxP
         agZgJV26L2uXFRZaPO+/T8QmAZCzJH5jTZiyohn6XrFvUmlLIe5fP4HdnTf+j6rqlJbM
         o38i9hoYCm0mB2XwfgmbNMpWUwKbaC2j5cCb1Owidk+Q8GrZ0nyj9UokgGEg1XHT7mQO
         pQ657lGD+jWhGWTNjJHLvDtZL1XGj4dwX4uOTErGHqvNzKR9YxeNLjom0dkwPznqEd4v
         tWKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681688; x=1797286488;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xwSTEdiN56k8nH7875+RJ2EEQiGgAoZfy4aYD3vB2fg=;
        b=MVDY2xMS8VEUBIr9dEpcD4Bebvp79f8jsyGdVzgdVaOnC+nP3pVLfVl2sRDOqx/SHa
         llTfOXiCur+VWYYTSedmcQ8K5SRT/SQvEHbRmL1SNrn1/DcjzY61lB4b4pqED9IIpQbQ
         Ue9CSIORjr/HFqjLDxn52WzR6uwYDEmtdY7QTs9fhAbV4sv4HiqP1SkJiAUwkRuFDHy3
         LwYCc5MYEY5yEI9ynIlXJ+XxyFMjHIbLi708kGQmglk2+s/ahpU6O3MocJ4xEvKlpTt0
         4l6j9pTp/A1bw+0ESE+6ta1vZgVFHu9AnnPbAchOPVTCVDRGq13ny1qdqBtoMrxZ5LfE
         gqVg==
X-Gm-Message-State: AB4q+uGHYCYykpuYNVqvR/xP0lNdngJzFcTdR4NlLN+bnyjmrm9PtSzn
	D6HYpgEDrwOeEK+TLh8Un+KaBdiEBTE0KytiK1L3p5OrOJfEXyxGo+JrMl4nchscNnJKPJ6q8xk
	0ec7fBaU=
X-Gm-Gg: AZFdTZd7qEPJFztzrzarUaTxx0izlGEIH75ObLSAyHwRJ2wOiippioNAteqPzBTM85w
	930VLEFf3orogbA68hZy6DlRrpac8txOAQDMGXPgiYwkZ4U4lvEoMpZdXzNKp0kYAM2ztCar+x3
	pjDMjBOan+smfIkp4zbX/6MB+El9AWTp9dIB3q0eaGTalYEnsNfNzrix5YZDfVSQrwL7vzHVmIo
	TWw6C09Hj++J2/Q7Om83XpGNz4T/OtxPi8UDIxzu70DE2FZ1IAeP63I8il9d7nflOJxzxdFXvv1
	wFkxWztm2YfJlE+fYOQTD9HmOzd/HddxZ1/x+wMoe5OVLjjjhHePjRU/KzCz+M1y1QDjj/DXjRt
	PoyV1vrEuHEu9jnWXe2CcH+EzyKykEvW08/yWAODoJu6ywsW/4aYJ1jqXz/kHKRRf9mzuSpaMCX
	Ubmdb3il0+qPj6PxW75bJaL4P38+5xlNQmQsBtJGCT275uYnN++8vHRG1ioutkX0lBPUCckslzA
	Nk3wNCHX7QoVlMfuBT2zxChl/ZtM8m0FoNZXI3cD97C1bZw0+7iC2cBQJs5hEAxcZlvRHNGlmLE
	EVDp0tgwLTJ2uSGGRPRwTZ+ebFaJ+FTJXZWL9xrQ9oyfUGwtRGdRAgVXZhv/mR1Gm0n83D1/BkJ
	UbMPk0ozN6w+SHsM09ofG38zq/smCI4kEIEk=
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id 5a478bee46e88-387521ca799mr12444324eec.35.1796681687749;
        Mon, 07 Dec 2026 14:14:47 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50235987eec.19.2026.12.07.14.14.47
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Subject: [PATCHSET 0/5] Inline completion optimizations
Date: Mon,  7 Dec 2026 15:13:06 -0700
Message-ID: <20261207221437.311540-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This patchset has 5 patches that help improve the "opcode completes
inline" case, which is an important one. Depending on the workload and
opcodes, improvements are in the 2-7% range - not huge, but also
nothing to scoff at.

 io_uring/io_uring.c | 107 +++++++++++++++++++++++++++-----------------
 io_uring/net.c      |  62 ++++++++++++++++++++-----
 io_uring/tw.c       |  38 ++++++++++++++++
 io_uring/tw.h       |  45 +++++--------------
 io_uring/wait.c     |  95 +++++++++++++++++++++++----------------
 io_uring/wait.h     |   4 +-
 6 files changed, 226 insertions(+), 125 deletions(-)

-- 
Jens Axboe

