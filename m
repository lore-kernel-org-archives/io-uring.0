Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467741;
	b=0CNVttiCXhub4xm7VOgasrBP7MKs8VwvpoAlzafdhZ7OGljLosomrwBfLoUFqz1GYxnK
	 K9TehlBOyJpP34Ct1QsPPgoJyVxsJAobK0Fk0NgaNxWk4iEWRemkO2Z6HQzuYIdxWrsWU
	 ebLdm1cYP0W4TFxw7Pj+ZYotin+tJ3ncblq6B+kv+MpwtGUMNa+dH+aw1vL7N7Qj0cg3b
	 NKIJpnoVUqbchv8aNSEiQ83pHbSfHE3o76LEVtI3cBV+14JTV7L5iMZw7g0NwnwokMhLK
	 qmfhoty5HaD4iagf++u7sbo8KalrtSTjUBQymj6Ykvaw2rYM/CFfr8dE2TO5lZBWYjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lAlZlG9Oq0sYG2QkPd/NWFRPMunTnLDEMITuFY2Xmvs=;
	b=TH0FBnmOksezFqpRduNB1FtucVL8VfvCGI1bXVq2xGN4EMwrMKtfROQSIHsS0XZbql2n
	 oGoplMepPPwXzJKiLZiKxNMopi8biHKKYcnsx+Lc7UpYV3DuNzNLZBOx33VWZEgBpEceW
	 kQP5YnNMCdH4C0yWIvwEnuzWkU0v6YE7jfSgJe9yH3yxQckrfwBuHs8LtDmTJdREhJzSR
	 xkSzhq4Nv6scstBkhXIoon+5ouB5uvfaRCK9T/g/a3bJTo3+9Zrg8l3sNHTz7jbODW7wo
	 C0N1U5kIK1osnCoN+V9nheS6WDsQw+hnx68+H6R/oxs/2S08IiSNion3tg5+fFa6KLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxoF6vjI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8778B606A32F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 10:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8778B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxoF6vjI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c71feeeaso2277378eec.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 02:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467740; x=1797072540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lAlZlG9Oq0sYG2QkPd/NWFRPMunTnLDEMITuFY2Xmvs=;
        b=JxoF6vjIIhCQ6dBv1jtgjdBGp/V7fQHQEcnbaDnWvYkSu3ino3eHJRhcQwM7W7skiy
         gWfN9k0AsJYblX4ReDnYSidr6RxwwYLTtVsVfeB7K8va/a06FgcQ1A2qDn3dkIppjoRe
         6cpYmSAUrW0xEyuQ2d4SUflCTxXNh5sgJhvPSqmx4P7SP9fNMCUK2sv4y/TMqn2dj91X
         XmYFJKQVyWx5WZIMmbTh0wys8TcDBWwHkixXJryuOV6cG0pd8u2qKEiSKgt27HHNHady
         +xHyMPIwUyOVzxw20rmRRhK9C/SFFOJETiM4mmlwvhVXlm7j7IfqKas6+5TQx8nbC/z4
         MX+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467740; x=1797072540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAlZlG9Oq0sYG2QkPd/NWFRPMunTnLDEMITuFY2Xmvs=;
        b=e0I2D+BnIag2knGEcOYHo3u2kJKtNaU101JfMWijrjJ4qOL0eYoxUNQacS+khn463h
         QDj6QR07hKPHoLLo19xVue7us0+ukBm65OHJv50xbfTiCT4ADEkZ0km8wEij7ARZAAxU
         vlSfMV3cXwsbSO8REPkC3MpxiwbAR4Ugm0BVP1sLj4yf9e0AtnhVmBxzxXrIe1DtxLi4
         BV3WyDblt6xms/Xee0iAIkZNOYEpdGN+7gqOCvgcsFQkT9U/V8bhGxe1gZ5LDMUN5+t+
         IFZ+ptc361VlvHEE9PU/WJn81ky6Sax3bFgywEKD9XAgE+MlJpLypvHViG7Rj+cFF8lq
         AfyA==
X-Forwarded-Encrypted: i=1; AL+hErF805EwMPnsfdE6qDZlc0unefsnTG5TSVNmgCdTOsbQkYihb5KkqWm0daUTt0myczUFKP34QpMLLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFvUdPN2C4/q+wJTfz5BWbt1Sj1xYxX2V1xPgHHKN15jn3fNdR1
	ba6eE6LveOK5pVLergmbIS3v1AZCiB9KhSpCGIBMjg5TB5NrJ4D/L1uy
X-Gm-Gg: AZFdTZcfUt50Xcaxok0Tc6VheI91no9LcUc2CJe3xk2IiTw+f0le9LEmkZp1iLcdIpo
	NCGI4dRzYirTpckmgPFz7Tdcbw81X/mAVzSkBPIQhmySzXn6Cb1EnKs/5/LrtEwnFZJ1RqzJLK/
	b20+jVTr2WF808Cp4+xj7Xy+vWsQLkEbeEUgpha8fYV5XMUD9c4+mW1gGF2iCO/aZU5rWi7TOit
	RDym5T0s03GCRbdMg/K/+ezY+ICMLiS2XN6S7uKd8O7cqrTFKhTCA9KT6kFd/VOcfw924R93LEf
	V0gTTiM1/VGMR/mBQmzk379EqKXZzIawzEjxYsDUutZuw0FzFGRr9LX3IFjGFGJHgyGzv9l/0I/
	/CvtRu29oF6i0ffJQgjhR8L1p3pf+GhGQSo6fJJnoyt3dsYiuDQqcTQilchxRL78l/pSuvgOPQP
	9gpr6sWwCybCAp10SJKEATKdjAoOZ0oWTiT0GG8JQ+ihvS8PPa7TgDF1D7QobVWJUz5Kh5wFdXk
	iEklE9Zp5N0v4fEgEzFuZTF7Q65lrmok2qN/Pt5SrQrOZ6i7Sc1WGtMEI0ntW5t7ZXi549lrcC4
	gC9HPQZmB2OFdgZ8/XkFwYhwBAWRLNq39nMzqZuQu/gZVUyulIJJeN7bpdON0a8+Kw==
X-Received: by 2002:a05:693c:880a:b0:385:5b47:8aad with SMTP id 5a478bee46e88-3875219f3f9mr4416839eec.19.1796467740345;
        Sat, 05 Dec 2026 02:49:00 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.48.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:48:59 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring: fix compat sendmsg retry and SQE_MIXED fdinfo
Date: Sat,  5 Dec 2026 10:48:52 +0000
Message-ID: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Two unrelated fixes. Patch 1 makes a retried SENDMSG or SENDMSG_ZC with
a control message work on a compat ring. Patch 2 makes the fdinfo SQ
dump of an SQE_MIXED ring list every SQE and nothing past the tail.

Tested in an x86_64 KVM guest on io_uring-7.4: the 32-bit sendmsg tests
and the fdinfo tests fail without the series and pass with it, and the
liburing tests show no new failures. The patch 1 test also fails on
6.12.120 and 6.6.163.

I used Claude Code to find the issues, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/fdinfo: don't skip the SQE after a 128-byte one

 io_uring/fdinfo.c | 1 -
 io_uring/net.c    | 8 ++++++++
 2 files changed, 8 insertions(+), 1 deletion(-)


base-commit: 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb
-- 
2.53.0

