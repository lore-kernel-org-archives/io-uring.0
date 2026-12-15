Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305240;
	b=TlmR8m3hQXw393LNDZ0Ca0kZRH0dDJkPtRTq+/Hoi7Q2Sw/XJroro7GwbecpgFiAjyjQ
	 prHECMFae7QNW0h1ABQtHHTVdYV8lStojN7xwvF6F5Ep3ZgYzglWxovDoJonhzNsFPI/f
	 kYyT9GTx9aCfCFjEKMFo4kvpok1rlKB6XFkvk8B40eLq7ZxafvK+3bVosSjfYlCi/0Deh
	 tmnw1SV3RTYdPr1Wpo7sXU2zjDsQBLpxU9C3bNX80SyDKTsJi8554ccO2ATdGoou6I5fZ
	 3fZG1n+vgkTzTr0hVh4fZG3h5w4OuplopoKpGuC9OBYSKlkX7uKCQzElG2gsFQJJnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U1zbxadwvAUUika44upne/zdyeUI+ZWKSyM/bE1DskY=;
	b=eRbQg4QjPcGdzlrHuSQApLWa9QJy+8cOJC3+A4jHnNfVNCa8qgy/Dys+XEsWJLSNQssC
	 nEMu+SdMSYPH06rSVbMvWJfrVi2jmKkqh22iOJsWvhsxtVVd02PNuWx7356wDuWxgHyU5
	 f9WdSrHpriINCyz8XaLVdkzrmFdcxfLZIrKvlkYwG2ZgHxRBFnwwarVopp7fhzP+sPo18
	 eBN/kDHUzN/4YeKXmVUEvdo7Va+Fd071I+slTzlDZUoTEXe2z65xUQCpVd+DyaSyjOVNl
	 R7P1/W4CLe8Ba5Qg8px7J7tEiiKcwI/mMTeznD4FiK93++6+xeFejebGWSlTF4EP+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Cxiq/qYA";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048DA606A326
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048DA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Cxiq/qYA
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f49818eabfso3063965ad.0
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797305239; x=1797910039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U1zbxadwvAUUika44upne/zdyeUI+ZWKSyM/bE1DskY=;
        b=Cxiq/qYAQYivbGbhQdeEycogEiJ03cfDdGGL0o3wlDOOQAz+NJ8RbsIIIvi6oA0YTq
         tHNeMpGJiiS7vj3E6tVTePcDc+kT3tMy0oShTXJ7hdY5RoXqZ1y2aLnCWftPAvzoVgkl
         9bFNColb1sDS55gHFRqZDm5A8T6g1Uoa3jD/gbLZwWd9aReLgZ4wtQyfvtW4T7DpXsCa
         hZ0ISe3TK48XcnkyndFhXFQ3fru9GYzGzDS/O34d5RlwyFxzEQMmJxnuhCfhuW2UmTvD
         nUE16TQqXnZSgRt53TVEXLom4DolQvSXCDR0J1MINltlatVZY4VmkOvoeYAkGCmLk2Vj
         ph1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305239; x=1797910039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U1zbxadwvAUUika44upne/zdyeUI+ZWKSyM/bE1DskY=;
        b=ExM4dd8FmgxHZblpaL5JefUXyjtQ7HXOqhAMzF/rZiF9V8SgnITtB/5YdkbcpcLNpx
         47t+F/y3JR2krOv73eSN/M6CNyB/8ggDqBxnSbbuXeHjfn78pMQEAHt8MLmQXzbxTY8f
         X3QPkVqTzjbnszHOwAIg/e38kPP8opVKmQK6tmu+QnDYKhUc/KOKxcE1J2LQ4Otl2dWH
         17+NqTAVplveMX/smh1J+ckZ5yQB84JOPefODsdzBsKFamLnTGFGRYCCI94h+6oF7G5P
         /dsGJ5AghUekWrXDzyPOEQEnRPk7iT2MgUH9kVVATi7D0KBhteukEOK/pb6z5DC8+5PX
         hnQg==
X-Gm-Message-State: AB4q+uFI8I+BAQtG8y5POBw3XLkna3RfVmUm5AfwP4St2iXKayTFEUeT
	1IYDo3roo0jBPVgP6tljRwQz7+8O7T9mMdZGHFADVCqVV0AuyqQuisymiwQOoDxqxI9ph8tte0M
	TjO8AgGo=
X-Gm-Gg: AZFdTZeMCXYAbweULj0cuadg3wTsuHjHscrQ39bdUD9CQ541KQmY3iJLDpvIMOV6cBK
	LlmESEASeyPPuVQqPCnlzAo1nSO4i+BVAWiwVDGNGDIr6b8Gj/L8KnuuX4GDYjITBFfBv+IEyz7
	phwcK8/3IVoYm821KD+EyJ2FeOaI4w06z10YvX1qhkLhCig0fxSLBigWhxhV+Md7shxwpTShhvW
	F+m2ID+lAvq9ZKGCX45WLtu10qMy9X7M0IiV/Wtae6MVTDQzqkgTAu01W7xBaD4bVJP28OgerOl
	Z0VtppavPyPWva7xjh8p4IojsAvh4/jxJUYt0r4NHnmoLkyVfVaL0nGIwzvBY5FkSfMm5RwDqCs
	/HUx+MWr/2eDD3WDgQZ5RmSiEKA6nsawop1hhc3rt3dlrPFbE9iAw/0FTqZznOb9zkTzRTGS1jD
	jCiuyN+chMLDeDs7Wke7cAH3oW24pBkCVIhTIRK1E9ZXOzuxxMAnYMyXg/Mnf2HB0VuM6uyqykI
	ava63Vn0lOWHiX+DgxFKmwE1Q1YJGiUjAFh0vJ7KnI/EtsH09CDVtozCoRxcu2+6v5a2ljxUJOr
	J8uSF/CjWvT4RgEaOVDakfiEjccyRpdPllf9x/tHMOoMklj6EncIsDrPWr2Wh2U5GJ9uXQlgCNd
	TTLn+mRB35JBiFven7fxa5zgNxcO3cnBanPI=
X-Received: by 2002:a17:903:2c07:b0:2ed:fd82:e905 with SMTP id d9443c01a7336-2f4a951682emr67367265ad.31.1797305239345;
        Mon, 14 Dec 2026 19:27:19 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cad1sm3497675ad.48.2026.12.14.19.27.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:27:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 2/3] io_uring/waitid: pass destination pointer to io_waitid_copy_si()
Date: Mon, 14 Dec 2026 20:25:57 -0700
Message-ID: <20261215032705.1249856-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215032705.1249856-1-axboe@kernel.dk>
References: <20261215032705.1249856-1-axboe@kernel.dk>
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

Pass the destination user siginfo pointer explicitly to
io_waitid_copy_si() and io_waitid_compat_copy_si() instead of reading
iw->infop directly. This prepares for multishot waitid, which writes
siginfo_t into a provided buffer rather than a single sqe->addr2
pointer.
---
 io_uring/waitid.c | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 562825282f1e..883384e64df3 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -222,13 +222,12 @@ static void io_waitid_arm(struct io_kiocb *req)
 	spin_unlock_irq(&iw->head->lock);
 }
 
-static bool io_waitid_compat_copy_si(struct io_waitid *iw, int signo)
+static bool io_waitid_compat_copy_si(struct io_waitid *iw, void __user *uinfo,
+				     int signo)
 {
-	struct compat_siginfo __user *infop;
+	struct compat_siginfo __user *infop = uinfo;
 	bool ret;
 
-	infop = (struct compat_siginfo __user *) iw->infop;
-
 	if (!user_write_access_begin(infop, sizeof(*infop)))
 		return false;
 
@@ -247,26 +246,27 @@ Efault:
 	goto done;
 }
 
-static bool io_waitid_copy_si(struct io_kiocb *req, int signo)
+static bool io_waitid_copy_si(struct io_kiocb *req,
+			      struct siginfo __user *infop, int signo)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	bool ret;
 
-	if (!iw->infop)
+	if (!infop)
 		return true;
 
 	if (io_is_compat(req->ctx))
-		return io_waitid_compat_copy_si(iw, signo);
+		return io_waitid_compat_copy_si(iw, infop, signo);
 
-	if (!user_write_access_begin(iw->infop, sizeof(*iw->infop)))
+	if (!user_write_access_begin(infop, sizeof(*infop)))
 		return false;
 
-	unsafe_put_user(signo, &iw->infop->si_signo, Efault);
-	unsafe_put_user(0, &iw->infop->si_errno, Efault);
-	unsafe_put_user(iw->info.cause, &iw->infop->si_code, Efault);
-	unsafe_put_user(iw->info.pid, &iw->infop->si_pid, Efault);
-	unsafe_put_user(iw->info.uid, &iw->infop->si_uid, Efault);
-	unsafe_put_user(iw->info.status, &iw->infop->si_status, Efault);
+	unsafe_put_user(signo, &infop->si_signo, Efault);
+	unsafe_put_user(0, &infop->si_errno, Efault);
+	unsafe_put_user(iw->info.cause, &infop->si_code, Efault);
+	unsafe_put_user(iw->info.pid, &infop->si_pid, Efault);
+	unsafe_put_user(iw->info.uid, &infop->si_uid, Efault);
+	unsafe_put_user(iw->info.status, &infop->si_status, Efault);
 	ret = true;
 done:
 	user_write_access_end();
@@ -278,6 +278,7 @@ Efault:
 
 static int io_waitid_finish(struct io_kiocb *req, int ret)
 {
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	int signo = 0;
 
 	if (ret > 0) {
@@ -285,7 +286,7 @@ static int io_waitid_finish(struct io_kiocb *req, int ret)
 		ret = 0;
 	}
 
-	if (!io_waitid_copy_si(req, signo))
+	if (!io_waitid_copy_si(req, iw->infop, signo))
 		ret = -EFAULT;
 	io_waitid_free(req);
 	return ret;
-- 
2.55.0

